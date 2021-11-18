package com.company.assembleegameclient.objects {
import com.company.assembleegameclient.engine3d.Point3D;
import com.company.assembleegameclient.map.Camera;
import com.company.assembleegameclient.map.Map;
import com.company.assembleegameclient.map.Square;
import com.company.assembleegameclient.objects.particles.HitEffect;
import com.company.assembleegameclient.objects.particles.SparkParticle;
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.util.FreeList;
import com.company.assembleegameclient.util.RandomUtil;
import com.company.assembleegameclient.util.TimeUtil;
import com.company.util.GraphicsUtil;
import com.company.util.Hit;
import com.company.util.PointUtil;
import com.company.util.Trig;

import flash.display.BitmapData;
import flash.display.GraphicsBitmapFill;
import flash.display.GraphicsGradientFill;
import flash.display.GraphicsPath;
import flash.geom.Matrix;
import flash.geom.Point;
import flash.geom.Vector3D;
import flash.utils.Dictionary;

import kabam.rotmg.messaging.impl.GameServerConnection;

public class Projectile extends BasicObject {

    private static var objBullIdToObjId_:Dictionary = new Dictionary();


    public var props_:ObjectProperties;

    public var containerProps_:ObjectProperties;

    public var projProps:ProjectileProperties;

    public var texture_:BitmapData;

    public var bulletId_:uint;

    public var bIdMod2Flip:int;

    public var bIdMod4Flip:int;

    public var phase:Number;

    public var ownerId_:int;

    public var containerType_:int;

    public var burstId:int;

    public var bulletType_:uint;

    public var damagesEnemies_:Boolean;

    public var damagesPlayers_:Boolean;

    public var damage_:int;

    public var sound_:String;

    public var startX:Number;

    public var startY:Number;

    public var startTime_:int;

    public var lastUpdateElapsed:int;

    public var halfway_:Number;

    public var angle:Number = 0;

    public var prevDirAngle:Number = 0;

    public var lifetime:Number = 1.0;

    public var sinAngle:Number;

    public var cosAngle:Number;

    public var multiHitDict_:Dictionary;

    public var multiHitVec:Vector.<int>;

    public var p_:Point3D;

    public var lifeMul_:Number;

    public var speedMul:Number;

    public var speedMod:Number;

    public var projHasConditions:Boolean;

    public var curPos:Point;

    public var projectileOwnerId:int;

    protected var shadowGradientFill_:GraphicsGradientFill;

    protected var shadowPath_:GraphicsPath;

    private var staticVector3D_:Vector3D;

    public function Projectile() {
        this.p_ = new Point3D(100);
        this.curPos = new Point();
        this.staticVector3D_ = new Vector3D();
        this.shadowGradientFill_ = new GraphicsGradientFill("radial", [0, 0], [0.5, 0], null, new Matrix());
        this.shadowPath_ = new GraphicsPath(GraphicsUtil.QUAD_COMMANDS, new Vector.<Number>());
        super();
    }

    public static function findObjId(param1:int, param2:uint):int {
        return objBullIdToObjId_[param2 << 24 | param1];
    }

    public static function getNewObjId(param1:int, param2:uint):int {
        var _loc3_:int = getNextFakeObjectId();
        objBullIdToObjId_[param2 << 24 | param1] = _loc3_;
        return _loc3_;
    }

    public static function removeObjId(param1:int, param2:uint):void {
    }

    public static function dispose():void {
        objBullIdToObjId_ = new Dictionary();
    }

    override public function addTo(param1:Map, param2:Number, param3:Number):Boolean {
        var _loc4_:Player = null;
        this.startX = param2;
        this.startY = param3;
        this.curPos = new Point(this.startX, this.startY);
        if (!super.addTo(param1, param2, param3)) {
            return false;
        }
        if (!this.containerProps_.flying_ && square.sink) {
            this.z_ = 0.1;
        } else if ((_loc4_ = param1.goDict_[this.ownerId_] as Player) != null && _loc4_.sinkLevel > 0) {
            this.z_ = 0.5 - 0.4 * (_loc4_.sinkLevel / 18);
        }
        if (this.ownerId_ == this.map_.player_.objectId_) {
            this.speedMul = Parameters.data.speedMul == 1 || this.ownerId_ != this.map_.player_.objectId_ ? this.speedMul : Parameters.data.speedMul;
        }
        return true;
    }

    override public function removeFromMap():void {
        super.removeFromMap();
        removeObjId(this.ownerId_, this.bulletId_);
        this.multiHitDict_ = null;
        this.multiHitVec = null;
        FreeList.deleteObject(this);
    }

    override public function update(param1:int, param2:int):Boolean {
        var _loc5_:* = undefined;
        var _loc16_:* = undefined;
        var _loc17_:* = undefined;
        var _loc18_:Player = null;
        var _loc9_:* = false;
        var _loc10_:Boolean = false;
        var _loc4_:Boolean = false;
        var _loc13_:int = 0;
        var _loc3_:* = false;
        var _loc6_:GameObject = null;
        var _loc8_:* = null;
        var _loc15_:* = undefined;
        var _loc14_:int = 0;
        var _loc12_:* = 0;
        var _loc7_:int;
        if ((_loc7_ = param1 - this.startTime_) > this.lifetime) {
            return false;
        }
        var _loc11_:GameServerConnection = this.map_.gs_.gsc_;
        this.curPos = this.positionAt(_loc7_);
        if (!moveTo(this.curPos.x, this.curPos.y) || this.square.tileType == 65535) {
            if (this.damagesPlayers_) {
                _loc11_.squareHit(param1, this.bulletId_, this.ownerId_);
            } else if (this.square.obj_) {
                if (!Parameters.data.noParticlesMaster || !Parameters.data.liteParticle) {
                    if (!this.texture_) {
                        _loc17_ = getColors(this.texture_);
                        this.map_.addObj(new HitEffect(_loc17_, 100, 3, this.angle, this.projProps.speed), this.curPos.x, this.curPos.y);
                    }
                }
            }
            return false;
        }
        _loc18_ = this.map_.player_;
        if (!((this.ownerId_ == _loc18_.objectId_ || this.projectileOwnerId == _loc18_.objectId_) && Parameters.data.PassesCover)) {
            if (_loc6_ = this.square.obj_) {
                if ((!(_loc8_ = _loc6_.props_).isEnemy_ || !this.damagesEnemies_) && (_loc8_.enemyOccupySquare_ || !this.projProps.passesCover_ && _loc8_.occupySquare_)) {
                    if (this.damagesPlayers_) {
                        _loc11_.otherHit(param1, this.bulletId_, this.ownerId_, _loc6_.objectId_);
                    } else if (!Parameters.data.noParticlesMaster) {
                        if (!this.texture_) {
                            _loc17_ = getColors(this.texture_);
                            this.map_.addObj(new HitEffect(_loc17_, 100, 3, this.angle, this.projProps.speed), this.curPos.x, this.curPos.y);
                        }
                    }
                    return false;
                }
            }
        }
        if (_loc6_ = getHit(this.curPos.x, this.curPos.y)) {
            _loc9_ = _loc18_ != null;
            _loc10_ = _loc6_.props_.isEnemy_;
            if (_loc4_ = _loc9_ && (this.damagesPlayers_ || _loc10_ && (this.ownerId_ == _loc18_.objectId_ || this.projectileOwnerId == _loc18_.objectId_))) {
                _loc13_ = _loc6_.damageWithDefense(this.damage_, _loc6_.defense_, this.projProps.armorPiercing_, _loc6_.condition_);
                _loc3_ = _loc6_.hp_ <= _loc13_;
                if (_loc6_ == _loc18_) {
                    if (!Parameters.data.noClip && _loc18_.subtractDamage(_loc13_, param1)) {
                        return false;
                    }
                    if (_loc15_ = this.projProps.effects_) {
                        _loc7_ = _loc15_.length;
                        _loc9_ = false;
                        _loc14_ = 0;
                        while (_loc14_ < _loc7_) {
                            if ((_loc12_ = uint(_loc15_[_loc14_])) > 32) {
                                _loc12_ = uint(1 << _loc12_ & Parameters.data.ssdebuffBitmask2);
                            } else {
                                _loc12_ = uint(1 << _loc12_ - 32 & Parameters.data.ssdebuffBitmask);
                            }
                            if (_loc12_ > 0) {
                                _loc9_ = true;
                            }
                            _loc14_++;
                        }
                        if (_loc9_) {
                            _loc6_.damage(true, _loc13_, null, false, this);
                        } else {
                            _loc6_.damage(true, _loc13_, this.projProps.effects_, false, this);
                            if (!Parameters.data.noClip) {
                                this.map_.gs_.hitQueue.push(new Hit(this.bulletId_, this.ownerId_));
                            }
                        }
                    } else {
                        _loc6_.damage(true, _loc13_, this.projProps.effects_, false, this);
                        if (!Parameters.data.noClip) {
                            this.map_.gs_.hitQueue.push(new Hit(this.bulletId_, this.ownerId_));
                        }
                    }
                } else if (_loc6_.props_.isEnemy_) {
                    if (_loc6_.objectType_ == 45363 && Parameters.o3ignore && Parameters.data.o3IgnoreType >= 1) {
                        return true;
                    }
                    _loc11_.enemyHit(param1, this.bulletId_, _loc6_.objectId_, _loc3_, this.ownerId_, this.projectileOwnerId);
                    _loc6_.damage(true, _loc13_, this.projProps.effects_, _loc3_, this);
                    if (isNaN(Parameters.dmgCounter[_loc6_.objectId_])) {
                        Parameters.dmgCounter[_loc6_.objectId_] = 0;
                    }
                    _loc5_ = _loc6_.objectId_;
                    _loc16_ = Parameters.dmgCounter[_loc5_] + _loc13_;
                    Parameters.dmgCounter[_loc5_] = _loc16_;
                } else if (!projProps.multiHit_) {
                    _loc11_.otherHit(param1, this.bulletId_, this.ownerId_, _loc6_.objectId_);
                }
            }
            if (!this.projProps.multiHit_) {
                return false;
            }
            this.multiHitDict_[_loc6_.objectId_] = true;
        }
        return true;
    }

    override public function draw(param1:Vector.<GraphicsBitmapFill>, param2:Camera, param3:int):void {
        var _loc4_:* = NaN;
        var _loc8_:int = 0;
        if (!Parameters.drawProj_) {
            return;
        }
        var _loc6_:BitmapData = this.texture_;
        if (!Parameters.data.noRotate) {
            _loc4_ = Number(props_.rotation_ == 0 ? 0 : Number(param3 / this.props_.rotation_));
        } else {
            _loc4_ = 0;
        }
        this.staticVector3D_.x = this.x_;
        this.staticVector3D_.y = this.y_;
        this.staticVector3D_.z = this.z_;
        var _loc7_:Number = this.projProps.faceDir_ || Parameters.data.projFace ? getDirectionAngle(TimeUtil.getModdedTime()) : Number(this.angle);
        var _loc5_:Number = !!this.projProps.noRotation_ ? param2.angleRad_ + props_.angleCorrection_ : Number(_loc7_ - param2.angleRad_ + this.props_.angleCorrection_ + _loc4_);
        p_.draw(param1, this.staticVector3D_, _loc5_, param2.wToS_, param2, _loc6_);
        if (this.projProps.particleTrail_ && !(Parameters.data.noParticlesMaster || Parameters.data.liteParticle)) {
            _loc8_ = 0;
            while (_loc8_ < 3) {
                if (!(this.map_ != null && this.map_.player_.objectId_ != this.ownerId_ && this.map_.player_.objectId_ != this.projectileOwnerId) || !(this.projProps.particleTrailIntensity_ == -1 && Math.random() * 100 > this.projProps.particleTrailIntensity_)) {
                    this.map_.addObj(new SparkParticle(100, this.projProps.particleTrailColor_, this.projProps.particleTrailLifetimeMS != -1 ? this.projProps.particleTrailLifetimeMS : 600, 0.5, RandomUtil.plusMinus(3), RandomUtil.plusMinus(3)), this.x_, this.y_);
                }
                _loc8_++;
            }
        }
    }

    public function reset(param1:int, param2:int, param3:int, param4:int, param5:Number, param6:int, param7:int, param8:String = "", param9:String = "", param10:Number = 1.0, param11:Number = 1.0, param12:ObjectProperties = null, param13:ProjectileProperties = null, param14:int = 0):void {
        var _loc16_:Number = NaN;
        clear();
        this.containerType_ = param1;
        this.bulletType_ = param2;
        this.ownerId_ = param3;
        this.bulletId_ = param4;
        this.burstId = param14;
        this.bIdMod2Flip = !!(this.bulletId_ % 2) ? 1 : -1;
        this.bIdMod4Flip = this.bulletId_ % 4 < 2 ? 1 : -1;
        this.phase = this.bulletId_ % 2 == 0 ? 0 : 3.141592653589793;
        this.angle = Trig.boundToPI(param5);
        this.sinAngle = Math.sin(this.angle);
        this.cosAngle = Math.cos(this.angle);
        this.startTime_ = param6;
        this.lifeMul_ = param10;
        this.speedMul = param11;
        this.objectId_ = getNewObjId(this.ownerId_, this.bulletId_);
        this.projectileOwnerId = param7;
        z_ = 0.5;
        if (param12 == null) {
            this.containerProps_ = ObjectLibrary.propsLibrary_[this.containerType_];
        } else {
            this.containerProps_ = param12;
        }
        if (param13 == null) {
            this.projProps = this.containerProps_.projectiles_[param2];
        } else {
            this.projProps = param13;
        }
        this.lifetime = this.projProps.lifetime * this.lifeMul_;
        this.halfway_ = this.lifetime * this.projProps.speed * 0.5;
        this.projHasConditions = this.projProps.effects_;
        var _loc17_:String = param8 != "" && this.projProps.objectId_ == param9 ? param8 : this.projProps.objectId_;
        this.props_ = ObjectLibrary.getPropsFromId(_loc17_);
        this.hasShadow_ = this.props_.shadowSize_ > 0;
        var _loc15_:TextureData = ObjectLibrary.typeToTextureData_[this.props_.type_];
        this.texture_ = _loc15_.getTexture(this.objectId_);
        this.damagesPlayers_ = this.containerProps_.isEnemy_;
        this.damagesEnemies_ = !this.damagesPlayers_ || this.projectileOwnerId != this.ownerId_;
        this.sound_ = this.containerProps_.oldSound_;
        this.multiHitDict_ = !!this.projProps.multiHit_ ? new Dictionary() : null;
        this.multiHitVec = !!this.projProps.multiHit_ ? new Vector.<int>(0) : null;
        if (this.projProps.size_ >= 0) {
            _loc16_ = this.projProps.size_;
        } else {
            _loc16_ = ObjectLibrary.getSizeFromType(this.containerType_);
        }
        this.p_.setSize(_loc16_ * 0.01 * 8);
        this.damage_ = 0;
        this.lastUpdateElapsed = 0;
        this.speedMod = 0;
    }

    public function setDamage(param1:int):void {
        this.damage_ = param1;
    }

    public function moveTo(param1:Number, param2:Number):Boolean {
        var _loc3_:* = null;
        var _loc4_:Number = NaN;
        var _loc5_:Number = NaN;
        var _loc6_:Square;
        if ((_loc6_ = map_.getSquare(param1, param2)) == null) {
            return false;
        }
        this.x_ = param1;
        this.y_ = param2;
        this.square = _loc6_;
        if (Parameters.data.autoDodge && this.damagesPlayers_) {
            _loc3_ = this.map_.player_;
            _loc4_ = 0.25 * (this.projProps.speed / 100);
            if (PointUtil.distanceSquaredXY(_loc3_.x_, _loc3_.y_, this.x_, this.y_) <= 0.5 + _loc4_) {
                _loc5_ = map_.enumGOAngles();
                _loc3_.walkPos.x = _loc3_.x_ + 0.25 * Math.cos(_loc5_);
                _loc3_.walkPos.y = _loc3_.y_ + 0.25 * Math.sin(_loc5_);
            }
        }
        return true;
    }

    public function getHit(param1:Number, param2:Number):GameObject {
        var _loc8_:Number = NaN;
        var _loc7_:Number = NaN;
        var _loc3_:Number = NaN;
        var _loc6_:* = Infinity;
        var _loc5_:* = null;
        var _loc4_:GameObject = null;
        if (this.damagesEnemies_) {
            for each(_loc4_ in this.map_.vulnEnemyDict_) {
                if (!(_loc4_.isInvulnerable && Parameters.data.passThroughInvuln && !this.projHasConditions)) {
                    if ((_loc8_ = _loc4_.x_ > param1 ? _loc4_.x_ - param1 : Number(param1 - _loc4_.x_)) <= 0.5) {
                        if ((_loc7_ = _loc4_.y_ > param2 ? _loc4_.y_ - param2 : Number(param2 - _loc4_.y_)) <= 0.5 && !(this.projProps.multiHit_ && this.multiHitDict_[_loc4_.objectId_])) {
                            return _loc4_;
                        }
                    }
                }
            }
        } else if (this.damagesPlayers_) {
            for each(_loc4_ in this.map_.vulnPlayerDict_) {
                if (!(this.projProps.multiHit_ && this.multiHitDict_[_loc4_.objectId_])) {
                    if ((_loc8_ = _loc4_.x_ > param1 ? _loc4_.x_ - param1 : Number(param1 - _loc4_.x_)) <= 0.5) {
                        if ((_loc7_ = _loc4_.y_ > param2 ? _loc4_.y_ - param2 : Number(param2 - _loc4_.y_)) <= 0.5) {
                            if (!(this.projProps.multiHit_ && this.multiHitDict_[_loc4_.objectId_]) && _loc4_ == this.map_.player_) {
                                return _loc4_;
                            }
                            _loc3_ = _loc8_ * _loc8_ + _loc7_ * _loc7_;
                            if (_loc3_ < _loc6_) {
                                _loc6_ = _loc3_;
                                _loc5_ = _loc4_;
                            }
                        }
                    }
                }
            }
        }
        return _loc5_;
    }

    private function positionAt(param1:int):Point {
        var _loc6_:Number = NaN;
        var _loc7_:int = 0;
        var _loc3_:Number = NaN;
        var _loc16_:int = 0;
        var _loc2_:Number = NaN;
        var _loc12_:Number = NaN;
        var _loc5_:Number = NaN;
        var _loc9_:Number = NaN;
        var _loc13_:Number = NaN;
        var _loc14_:Number = NaN;
        var _loc15_:Number = NaN;
        var _loc8_:Number = NaN;
        var _loc11_:Number = NaN;
        var _loc10_:Point;
        (_loc10_ = new Point()).x = this.startX;
        _loc10_.y = this.startY;
        var _loc4_:Number = this.projProps.speed * this.speedMul;
        if (this.projProps.acceleration == 0 || param1 < this.projProps.accelerationDelay) {
            _loc6_ = param1 * _loc4_;
        } else {
            if (this.projProps.speedClamp != -1) {
                _loc3_ = this.projProps.speedClamp / 10000;
                _loc2_ = Math.abs(this.projProps.speedClamp - this.projProps.realSpeed * this.speedMul);
                _loc7_ = _loc2_ / Math.abs(this.projProps.acceleration) * 1000;
                _loc7_ = Math.min(param1 - this.projProps.accelerationDelay, _loc7_);
                if (param1 - this.projProps.accelerationDelay - _loc7_ > 0) {
                    _loc16_ = param1 - this.projProps.accelerationDelay - _loc7_;
                }
            } else {
                _loc7_ = this.lifetime - this.projProps.accelerationDelay;
            }
            _loc6_ = this.projProps.accelerationDelay * _loc4_ + _loc7_ * _loc4_ + _loc7_ * _loc7_ / 1000 * 0.5 * (this.projProps.acceleration / 10000) + _loc16_ * _loc3_;
        }
        if (this.projProps.wavy_) {
            _loc12_ = 6 * 3.141592653589793;
            _loc5_ = 3.141592653589793 / 64;
            _loc9_ = this.angle + _loc5_ * Math.sin(this.phase + _loc12_ * param1 / 1000);
            _loc10_.x += _loc6_ * Math.cos(_loc9_);
            _loc10_.y += _loc6_ * Math.sin(_loc9_);
        } else if (this.projProps.parametric) {
            _loc13_ = param1 / this.projProps.lifetime * 2 * 3.141592653589793;
            _loc14_ = Math.sin(_loc13_) * this.bIdMod2Flip;
            _loc15_ = Math.sin(2 * _loc13_) * this.bIdMod4Flip;
            _loc10_.x += (_loc14_ * this.cosAngle - _loc15_ * this.sinAngle) * this.projProps.magnitude;
            _loc10_.y += (_loc14_ * this.sinAngle + _loc15_ * this.cosAngle) * this.projProps.magnitude;
        } else {
            if (this.projProps.boomerang_) {
                _loc8_ = this.projProps.lifetime * (this.projProps.speed * this.speedMul) / 2;
                if (_loc6_ > _loc8_) {
                    _loc6_ = _loc8_ - (_loc6_ - _loc8_);
                }
            }
            _loc10_.x += _loc6_ * this.cosAngle;
            _loc10_.y += _loc6_ * this.sinAngle;
            if (this.projProps.amplitude != 0) {
                _loc11_ = this.projProps.amplitude * Math.sin(this.phase + param1 / this.projProps.lifetime * this.projProps.frequency * 2 * 3.141592653589793);
                _loc10_.x += _loc11_ * Math.cos(this.angle + 3.141592653589793 / 2);
                _loc10_.y += _loc11_ * Math.sin(this.angle + 3.141592653589793 / 2);
            }
        }
        return _loc10_;
    }

    private function getDirectionAngle(param1:int):Number {
        var _loc2_:int = param1 - this.startTime_;
        var _loc6_:Point;
        var _loc3_:Number = (_loc6_ = this.positionAt(_loc2_ + 16)).x - x_;
        var _loc4_:Number = _loc6_.y - y_;
        if (_loc3_ == 0 && _loc4_ == 0) {
            return this.prevDirAngle;
        }
        var _loc5_:Number = Math.atan2(_loc4_, _loc3_);
        this.prevDirAngle = _loc5_;
        return _loc5_;
    }
}
}

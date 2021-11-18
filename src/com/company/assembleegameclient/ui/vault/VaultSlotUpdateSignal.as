package com.company.assembleegameclient.ui.vault {
import org.osflash.signals.Signal;

public class VaultSlotUpdateSignal extends Signal {


    public function VaultSlotUpdateSignal() {
        super(int, int);
    }
}
}

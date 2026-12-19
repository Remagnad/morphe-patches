package com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.model;

import com.honeyspace.common.log.SALogging;
import com.samsung.android.rubin.sdk.common.ContractKey;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SettingsMenu {

    @ContractKey(key = "result")
    private final List<String> menus;

    @ContractKey(key = SALogging.Constants.Detail.KEY_TYPE)
    private final String type;

    /* JADX WARN: Multi-variable type inference failed */
    public SettingsMenu() {
        this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ SettingsMenu copy$default(SettingsMenu settingsMenu, String str, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = settingsMenu.type;
        }
        if ((i6 & 2) != 0) {
            list = settingsMenu.menus;
        }
        return settingsMenu.copy(str, list);
    }

    public final String component1() {
        return this.type;
    }

    public final List<String> component2() {
        return this.menus;
    }

    public final SettingsMenu copy(String str, List<String> list) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        k.m(list, "menus");
        return new SettingsMenu(str, list);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SettingsMenu)) {
            return false;
        }
        SettingsMenu settingsMenu = (SettingsMenu) obj;
        return k.d(this.type, settingsMenu.type) && k.d(this.menus, settingsMenu.menus);
    }

    public final List<String> getMenus() {
        return this.menus;
    }

    public final String getType() {
        return this.type;
    }

    public int hashCode() {
        return this.menus.hashCode() + (this.type.hashCode() * 31);
    }

    public String toString() {
        return "SettingsMenu(type=" + this.type + ", menus=" + this.menus + ')';
    }

    public SettingsMenu(String str, List<String> list) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        k.m(list, "menus");
        this.type = str;
        this.menus = list;
    }

    public /* synthetic */ SettingsMenu(String str, List list, int i6, f fVar) {
        this((i6 & 1) != 0 ? "UNKNOWN" : str, (i6 & 2) != 0 ? new ArrayList() : list);
    }
}

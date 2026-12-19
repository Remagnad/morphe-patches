package com.honeyspace.sdk.source;

import android.content.ComponentName;
import com.honeyspace.sdk.database.field.HiddenType;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public interface DefaultLayoutDataSource {
    HashMap<ComponentName, HiddenType> getHiddenApps();
}

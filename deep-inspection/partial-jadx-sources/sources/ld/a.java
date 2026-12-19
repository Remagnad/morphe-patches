package ld;

import android.content.ComponentName;
import android.content.Context;
import android.util.Base64;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends f {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f16845l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context) {
        super(context);
        k.m(context, "context");
        this.f16845l = "FilteredItemProvider[BlockItems]";
        String[] stringArray = this.f16855e.getResources().getStringArray(R.array.block_list_for_suggested_apps);
        k.l(stringArray, "cmpList");
        if (stringArray.length == 0) {
            return;
        }
        for (String str : stringArray) {
            try {
                byte[] bArrDecode = Base64.decode(str, 2);
                k.l(bArrDecode, "decode(cmp, Base64.NO_WRAP)");
                ComponentKey componentKeyB = b(ComponentName.unflattenFromString(new String(bArrDecode, dn.a.f9100a)));
                if (componentKeyB != null) {
                    this.f16859k.add(componentKeyB);
                }
            } catch (RuntimeException unused) {
                throw new IllegalStateException(("decode error : " + str).toString());
            }
        }
        this.f16859k.removeIf(new e(0));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16845l;
    }
}

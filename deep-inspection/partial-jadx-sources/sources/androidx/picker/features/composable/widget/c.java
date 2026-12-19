package androidx.picker.features.composable.widget;

import android.widget.CompoundButton;
import androidx.picker.loader.select.SelectableItem;
import n0.f;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2305e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2306h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2307i;

    public /* synthetic */ c(int i6, Object obj, Object obj2) {
        this.f2305e = i6;
        this.f2306h = obj;
        this.f2307i = obj2;
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
        int i6 = this.f2305e;
        Object obj = this.f2307i;
        Object obj2 = this.f2306h;
        switch (i6) {
            case 0:
                ComposableAllAppSwitchViewHolder.m24bindData$lambda4((ComposableAllAppSwitchViewHolder) obj2, (SelectableItem) obj, compoundButton, z2);
                break;
            default:
                tm.a.R("ToggleCommandViewHolder", "switchChecked: " + z2);
                ((f) obj2).d(((rh.a) obj).f21767a, new sh.a(z2));
                break;
        }
    }
}

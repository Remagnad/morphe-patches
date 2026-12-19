package androidx.appcompat.widget;

import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.widget.ListAdapter;
import androidx.appcompat.app.AlertController$RecycleListView;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements n0, DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f.p f1066e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ListAdapter f1067h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f1068i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AppCompatSpinner f1069j;

    public i0(AppCompatSpinner appCompatSpinner) {
        this.f1069j = appCompatSpinner;
    }

    @Override // androidx.appcompat.widget.n0
    public final boolean a() {
        f.p pVar = this.f1066e;
        if (pVar != null) {
            return pVar.isShowing();
        }
        return false;
    }

    @Override // androidx.appcompat.widget.n0
    public final int b() {
        return 0;
    }

    @Override // androidx.appcompat.widget.n0
    public final void c(int i6) {
        Log.e("AppCompatSpinner", "Cannot set horizontal offset for MODE_DIALOG, ignoring");
    }

    @Override // androidx.appcompat.widget.n0
    public final CharSequence d() {
        return this.f1068i;
    }

    @Override // androidx.appcompat.widget.n0
    public final void dismiss() {
        f.p pVar = this.f1066e;
        if (pVar != null) {
            pVar.dismiss();
            this.f1066e = null;
        }
    }

    @Override // androidx.appcompat.widget.n0
    public final void e(CharSequence charSequence) {
        this.f1068i = charSequence;
    }

    @Override // androidx.appcompat.widget.n0
    public final void f(Drawable drawable) {
        Log.e("AppCompatSpinner", "Cannot set popup background for MODE_DIALOG, ignoring");
    }

    @Override // androidx.appcompat.widget.n0
    public final void g(int i6) {
        Log.e("AppCompatSpinner", "Cannot set vertical offset for MODE_DIALOG, ignoring");
    }

    @Override // androidx.appcompat.widget.n0
    public final Drawable getBackground() {
        return null;
    }

    @Override // androidx.appcompat.widget.n0
    public final void i(int i6) {
        Log.e("AppCompatSpinner", "Cannot set horizontal (original) offset for MODE_DIALOG, ignoring");
    }

    @Override // androidx.appcompat.widget.n0
    public final void j(int i6, int i10) {
        if (this.f1067h == null) {
            return;
        }
        AppCompatSpinner appCompatSpinner = this.f1069j;
        f.o oVar = new f.o(appCompatSpinner.getPopupContext());
        CharSequence charSequence = this.f1068i;
        if (charSequence != null) {
            ((f.k) oVar.f10082h).f9991d = charSequence;
        }
        ListAdapter listAdapter = this.f1067h;
        int selectedItemPosition = appCompatSpinner.getSelectedItemPosition();
        f.k kVar = (f.k) oVar.f10082h;
        kVar.f10000m = listAdapter;
        kVar.f10001n = this;
        kVar.f10006s = selectedItemPosition;
        kVar.f10005r = true;
        f.p pVarB = oVar.b();
        this.f1066e = pVarB;
        AlertController$RecycleListView alertController$RecycleListView = pVarB.f10088k.f10060g;
        g0.d(alertController$RecycleListView, i6);
        g0.c(alertController$RecycleListView, i10);
        this.f1066e.show();
    }

    @Override // androidx.appcompat.widget.n0
    public final int k() {
        return 0;
    }

    @Override // androidx.appcompat.widget.n0
    public final void n(ListAdapter listAdapter) {
        this.f1067h = listAdapter;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        AppCompatSpinner appCompatSpinner = this.f1069j;
        appCompatSpinner.setSelection(i6);
        if (appCompatSpinner.getOnItemClickListener() != null) {
            appCompatSpinner.performItemClick(null, i6, this.f1067h.getItemId(i6));
        }
        dismiss();
    }
}

package f;

import android.content.DialogInterface;
import android.view.View;
import android.widget.AdapterView;
import androidx.appcompat.widget.AppCompatSpinner;

/* JADX INFO: loaded from: classes.dex */
public final class i implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9978e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9979h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9980i;

    public /* synthetic */ i(int i6, Object obj, Object obj2) {
        this.f9978e = i6;
        this.f9980i = obj;
        this.f9979h = obj2;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
        int i10 = this.f9978e;
        Object obj = this.f9980i;
        switch (i10) {
            case 0:
                k kVar = (k) obj;
                DialogInterface.OnClickListener onClickListener = kVar.f10001n;
                n nVar = (n) this.f9979h;
                onClickListener.onClick(nVar.f10055b, i6);
                if (!kVar.f10005r) {
                    nVar.f10055b.dismiss();
                }
                break;
            default:
                androidx.appcompat.widget.l0 l0Var = (androidx.appcompat.widget.l0) obj;
                l0Var.K.setSelection(i6);
                AppCompatSpinner appCompatSpinner = l0Var.K;
                if (appCompatSpinner.getOnItemClickListener() != null) {
                    appCompatSpinner.performItemClick(view, i6, l0Var.I.getItemId(i6));
                }
                l0Var.dismiss();
                break;
        }
    }
}

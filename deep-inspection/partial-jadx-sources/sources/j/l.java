package j;

import android.view.View;
import androidx.appcompat.widget.s4;
import y0.k1;
import y0.l1;

/* JADX INFO: loaded from: classes.dex */
public final class l extends l1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f14694a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f14695b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f14696c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f14697d;

    public l(m mVar) {
        this.f14694a = 0;
        this.f14697d = mVar;
        this.f14695b = false;
        this.f14696c = 0;
    }

    @Override // y0.l1, y0.k1
    public final void a(View view) {
        switch (this.f14694a) {
            case 1:
                this.f14695b = true;
                break;
        }
    }

    @Override // y0.l1, y0.k1
    public final void b() {
        int i6 = this.f14694a;
        Object obj = this.f14697d;
        switch (i6) {
            case 0:
                if (!this.f14695b) {
                    this.f14695b = true;
                    k1 k1Var = ((m) obj).f14701d;
                    if (k1Var != null) {
                        k1Var.b();
                    }
                    break;
                }
                break;
            default:
                ((s4) obj).f1291a.setVisibility(0);
                break;
        }
    }

    @Override // y0.k1
    public final void c() {
        int i6 = this.f14694a;
        Object obj = this.f14697d;
        switch (i6) {
            case 0:
                int i10 = this.f14696c + 1;
                this.f14696c = i10;
                m mVar = (m) obj;
                if (i10 == mVar.f14698a.size()) {
                    k1 k1Var = mVar.f14701d;
                    if (k1Var != null) {
                        k1Var.c();
                    }
                    this.f14696c = 0;
                    this.f14695b = false;
                    mVar.f14702e = false;
                }
                break;
            default:
                if (!this.f14695b) {
                    ((s4) obj).f1291a.setVisibility(this.f14696c);
                }
                break;
        }
    }

    public l(s4 s4Var, int i6) {
        this.f14694a = 1;
        this.f14697d = s4Var;
        this.f14696c = i6;
        this.f14695b = false;
    }
}

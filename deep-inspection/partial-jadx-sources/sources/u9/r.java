package u9;

import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import d9.r0;

/* JADX INFO: loaded from: classes.dex */
public final class r extends h {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f23771j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final r0 f23772k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(r0 r0Var, int i6) {
        super(r0Var);
        this.f23771j = i6;
        if (i6 != 1) {
            this.f23772k = r0Var;
        } else {
            super(r0Var);
            this.f23772k = r0Var;
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        switch (this.f23771j) {
            case 0:
                return "ListSmallCardItemViewHolder";
            default:
                return "PredictionAppShortcutsCardItemViewHolder";
        }
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:3:0x0004. Please report as an issue. */
    @Override // u9.h
    public final ViewDataBinding q() {
        int i6 = this.f23771j;
        r0 r0Var = this.f23772k;
        switch (i6) {
        }
        return r0Var;
    }

    @Override // u9.h
    public final ImageView r() {
        int i6 = this.f23771j;
        r0 r0Var = this.f23772k;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return r0Var.f8564e;
    }

    @Override // u9.h
    public final void v(c cVar) {
        r0 r0Var = this.f23772k;
        switch (this.f23771j) {
            case 0:
                gi.k.m(cVar, "cardItem");
                r0Var.c(cVar);
                break;
            default:
                gi.k.m(cVar, "cardItem");
                r0Var.c(cVar);
                break;
        }
    }

    @Override // u9.h
    public final void w(String str) {
        switch (this.f23771j) {
            case 0:
                r0 r0Var = this.f23772k;
                r0Var.f8566i.setContrastWord(str);
                r0Var.f8567j.setContrastWord(str);
                break;
        }
    }
}

package m6;

import android.os.CountDownTimer;

/* JADX INFO: loaded from: classes.dex */
public final class u extends CountDownTimer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ v f17532a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(v vVar, long j10, long j11) {
        super(j10, j11);
        this.f17532a = vVar;
    }

    @Override // android.os.CountDownTimer
    public final void onFinish() {
        v vVar = this.f17532a;
        if (vVar.f17535i && vVar.getVisibility() == 0) {
            vVar.setVisibility(4);
        }
    }

    @Override // android.os.CountDownTimer
    public final void onTick(long j10) {
    }
}

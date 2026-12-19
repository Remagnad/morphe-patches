package g;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Drawable.Callback {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11322e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11323h;

    public c(s3.b bVar) {
        this.f11323h = bVar;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        switch (this.f11322e) {
            case 0:
                break;
            default:
                ((s3.b) this.f11323h).invalidateSelf();
                break;
        }
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j10) {
        switch (this.f11322e) {
            case 0:
                Drawable.Callback callback = (Drawable.Callback) this.f11323h;
                if (callback != null) {
                    callback.scheduleDrawable(drawable, runnable, j10);
                }
                break;
            default:
                ((s3.b) this.f11323h).scheduleSelf(runnable, j10);
                break;
        }
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        switch (this.f11322e) {
            case 0:
                Drawable.Callback callback = (Drawable.Callback) this.f11323h;
                if (callback != null) {
                    callback.unscheduleDrawable(drawable, runnable);
                }
                break;
            default:
                ((s3.b) this.f11323h).unscheduleSelf(runnable);
                break;
        }
    }
}

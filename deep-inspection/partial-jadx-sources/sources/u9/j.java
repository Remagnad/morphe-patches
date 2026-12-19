package u9;

import android.graphics.drawable.Drawable;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f23752e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ImageView f23753h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Drawable f23754i;

    public /* synthetic */ j(ImageView imageView, Drawable drawable, int i6) {
        this.f23752e = i6;
        this.f23753h = imageView;
        this.f23754i = drawable;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f23752e;
        Drawable drawable = this.f23754i;
        ImageView imageView = this.f23753h;
        switch (i6) {
            case 0:
                imageView.setImageDrawable(drawable);
                break;
            case 1:
                imageView.setImageDrawable(drawable);
                break;
            default:
                imageView.setImageDrawable(drawable);
                break;
        }
    }
}

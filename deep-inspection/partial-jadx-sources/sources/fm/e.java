package fm;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.widget.ImageView;
import java.io.IOException;
import nn.a0;
import nn.b0;
import nn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements nn.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ImageView f11262a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f11263b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Resources f11264c;

    public e(ImageView imageView, int i6, Resources resources) {
        this.f11262a = imageView;
        this.f11263b = i6;
        this.f11264c = resources;
    }

    @Override // nn.e
    public final void a(x xVar, a0 a0Var) {
        ImageView imageView = this.f11262a;
        xn.e eVarX = null;
        try {
            try {
                eVarX = ((b0) a0Var.f18340m).f18349i.X();
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(eVarX);
                if (bitmapDecodeStream == null) {
                    throw new NullPointerException();
                }
                imageView.post(new android.support.v4.media.j(13, this, bitmapDecodeStream));
                if (eVarX != null) {
                    eVarX.close();
                }
                a0Var.close();
            } catch (Exception unused) {
                imageView.post(new d(this, 1));
                if (0 != 0) {
                }
            }
        } catch (Throwable th2) {
            if (0 != 0) {
                eVarX.close();
            }
            a0Var.close();
            throw th2;
        }
    }

    @Override // nn.e
    public final void b(x xVar, IOException iOException) {
        this.f11262a.post(new d(this, 0));
    }
}

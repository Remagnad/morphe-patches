package i;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class c extends b {
    public c(Context context) {
        super(context, false);
    }

    private void b(Canvas canvas) {
        Rect rect = this.f13994h;
        int i6 = rect.left;
        int i10 = rect.right;
        int i11 = rect.top;
        int i12 = rect.bottom;
        int i13 = this.f13993g & 1;
        int i14 = this.f13987a;
        if (i13 != 0) {
            Drawable drawable = this.f13988b;
            drawable.setBounds(i6, i12, i6 + i14, i12 + i14);
            drawable.draw(canvas);
        }
        if ((this.f13993g & 2) != 0) {
            Drawable drawable2 = this.f13989c;
            drawable2.setBounds(i10 - i14, i12, i10, i12 + i14);
            drawable2.draw(canvas);
        }
        if ((this.f13993g & 4) != 0) {
            Drawable drawable3 = this.f13990d;
            drawable3.setBounds(i6, i11 - i14, i6 + i14, i11);
            drawable3.draw(canvas);
        }
        if ((this.f13993g & 8) != 0) {
            Drawable drawable4 = this.f13991e;
            drawable4.setBounds(i10 - i14, i11 - i14, i10, i11);
            drawable4.draw(canvas);
        }
    }

    @Override // i.b
    public final void a(View view, Canvas canvas) {
        int left;
        int top;
        if (view.getTranslationY() != 0.0f) {
            left = Math.round(view.getX());
            top = Math.round(view.getY());
        } else {
            left = view.getLeft();
            top = view.getTop();
        }
        this.f13994h.set(left, top, view.getWidth() + left, view.getHeight() + top);
        b(canvas);
    }

    public final void e(int i6, int i10, int i11, Canvas canvas) {
        this.f13994h.set(0, i6, i10, i11);
        b(canvas);
    }
}

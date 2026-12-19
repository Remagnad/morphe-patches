package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.util.AttributeSet;
import android.widget.ImageButton;
import android.widget.ImageView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatImageButton extends ImageButton {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s f786e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final z f787h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f788i;

    public AppCompatImageButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.imageButtonStyle);
    }

    @Override // android.widget.ImageView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        s sVar = this.f786e;
        if (sVar != null) {
            sVar.a();
        }
        z zVar = this.f787h;
        if (zVar != null) {
            zVar.a();
        }
    }

    public ColorStateList getSupportBackgroundTintList() {
        s sVar = this.f786e;
        if (sVar != null) {
            return sVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        s sVar = this.f786e;
        if (sVar != null) {
            return sVar.c();
        }
        return null;
    }

    public ColorStateList getSupportImageTintList() {
        j4 j4Var;
        z zVar = this.f787h;
        if (zVar == null || (j4Var = zVar.f1385b) == null) {
            return null;
        }
        return (ColorStateList) j4Var.f1119c;
    }

    public PorterDuff.Mode getSupportImageTintMode() {
        j4 j4Var;
        z zVar = this.f787h;
        if (zVar == null || (j4Var = zVar.f1385b) == null) {
            return null;
        }
        return (PorterDuff.Mode) j4Var.f1120d;
    }

    @Override // android.widget.ImageView, android.view.View
    public final boolean hasOverlappingRendering() {
        return ((this.f787h.f1384a.getBackground() instanceof RippleDrawable) ^ true) && super.hasOverlappingRendering();
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        s sVar = this.f786e;
        if (sVar != null) {
            sVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i6) {
        super.setBackgroundResource(i6);
        s sVar = this.f786e;
        if (sVar != null) {
            sVar.f(i6);
        }
    }

    @Override // android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        super.setImageBitmap(bitmap);
        z zVar = this.f787h;
        if (zVar != null) {
            zVar.a();
        }
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        z zVar = this.f787h;
        if (zVar != null && drawable != null && !this.f788i) {
            zVar.f1386c = drawable.getLevel();
        }
        super.setImageDrawable(drawable);
        if (zVar != null) {
            zVar.a();
            if (this.f788i) {
                return;
            }
            ImageView imageView = zVar.f1384a;
            if (imageView.getDrawable() != null) {
                imageView.getDrawable().setLevel(zVar.f1386c);
            }
        }
    }

    @Override // android.widget.ImageView
    public void setImageLevel(int i6) {
        super.setImageLevel(i6);
        this.f788i = true;
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i6) {
        this.f787h.c(i6);
    }

    @Override // android.widget.ImageView
    public void setImageURI(Uri uri) {
        super.setImageURI(uri);
        z zVar = this.f787h;
        if (zVar != null) {
            zVar.a();
        }
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        s sVar = this.f786e;
        if (sVar != null) {
            sVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        s sVar = this.f786e;
        if (sVar != null) {
            sVar.i(mode);
        }
    }

    public void setSupportImageTintList(ColorStateList colorStateList) {
        z zVar = this.f787h;
        if (zVar != null) {
            if (zVar.f1385b == null) {
                zVar.f1385b = new j4();
            }
            j4 j4Var = zVar.f1385b;
            j4Var.f1119c = colorStateList;
            j4Var.f1118b = true;
            zVar.a();
        }
    }

    public void setSupportImageTintMode(PorterDuff.Mode mode) {
        z zVar = this.f787h;
        if (zVar != null) {
            if (zVar.f1385b == null) {
                zVar.f1385b = new j4();
            }
            j4 j4Var = zVar.f1385b;
            j4Var.f1120d = mode;
            j4Var.f1117a = true;
            zVar.a();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCompatImageButton(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        i4.a(context);
        this.f788i = false;
        h4.a(getContext(), this);
        s sVar = new s(this);
        this.f786e = sVar;
        sVar.d(attributeSet, i6);
        z zVar = new z(this);
        this.f787h = zVar;
        zVar.b(attributeSet, i6);
    }
}

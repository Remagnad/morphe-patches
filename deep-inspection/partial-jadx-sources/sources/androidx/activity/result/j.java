package androidx.activity.result;

import a7.l;
import android.util.SparseArray;
import android.view.View;
import androidx.appcompat.widget.x2;
import com.google.android.material.datepicker.MaterialDatePicker;
import java.nio.charset.Charset;
import nn.r;
import y0.x;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class j implements x {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f690e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f691h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f692i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f693j;

    public j(int i6, r rVar, byte[] bArr) {
        this.f692i = rVar;
        this.f690e = i6;
        this.f693j = bArr;
        this.f691h = 0;
    }

    public static j a(r rVar, String str) {
        Charset charsetForName;
        Charset charset = on.c.f19553i;
        if (rVar != null) {
            try {
                String str2 = rVar.f18451b;
                charsetForName = str2 != null ? Charset.forName(str2) : null;
            } catch (IllegalArgumentException unused) {
            }
            if (charsetForName == null) {
                try {
                    rVar = r.a(rVar + "; charset=utf-8");
                } catch (IllegalArgumentException unused2) {
                    rVar = null;
                }
            } else {
                charset = charsetForName;
            }
        }
        byte[] bytes = str.getBytes(charset);
        int length = bytes.length;
        long length2 = bytes.length;
        long j10 = 0;
        long j11 = length;
        byte[] bArr = on.c.f19545a;
        if ((j10 | j11) < 0 || j10 > length2 || length2 - j10 < j11) {
            throw new ArrayIndexOutOfBoundsException();
        }
        return new j(length, rVar, bytes);
    }

    @Override // y0.x
    public final y1 f(View view, y1 y1Var) {
        int i6 = y1Var.f25905a.f(7).f21082b;
        int i10 = this.f690e;
        Object obj = this.f692i;
        if (i10 >= 0) {
            View view2 = (View) obj;
            view2.getLayoutParams().height = this.f690e + i6;
            view2.setLayoutParams(view2.getLayoutParams());
        }
        View view3 = (View) obj;
        view3.setPadding(view3.getPaddingLeft(), this.f691h + i6, view3.getPaddingRight(), view3.getPaddingBottom());
        return y1Var;
    }

    public j(MaterialDatePicker materialDatePicker, int i6, View view, int i10) {
        this.f693j = materialDatePicker;
        this.f690e = i6;
        this.f692i = view;
        this.f691h = i10;
    }

    public j(l lVar, x2 x2Var) {
        this.f692i = new SparseArray();
        this.f693j = lVar;
        this.f690e = x2Var.i(26, 0);
        this.f691h = x2Var.i(47, 0);
    }
}

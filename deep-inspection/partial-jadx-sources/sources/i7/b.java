package i7;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.PersistableBundle;
import android.util.AttributeSet;
import android.view.View;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import f.o;

/* JADX INFO: loaded from: classes.dex */
public final class b implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f14101e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CharSequence f14102h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f14103i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f14104j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View.OnClickListener f14105k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public o f14106l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f14107m;

    public b(Context context, AttributeSet attributeSet) {
        this.f14103i = 0;
        this.f14107m = 0;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, e7.f.f9242b);
        this.f14102h = typedArrayObtainStyledAttributes.getString(1);
        this.f14105k = null;
        int i6 = typedArrayObtainStyledAttributes.getInt(2, 0);
        if (i6 < 0 || i6 > 8) {
            throw new IllegalArgumentException("Not a ButtonType");
        }
        this.f14101e = i6;
        this.f14104j = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final PersistableBundle a(String str) {
        String str2;
        PersistableBundle persistableBundle = new PersistableBundle();
        String strConcat = str.concat("_text");
        String string = this.f14102h.toString();
        if (string.length() > 50) {
            string = String.format("%s…", string.substring(0, 49));
        }
        persistableBundle.putString(strConcat, string);
        String strConcat2 = str.concat("_type");
        switch (this.f14101e) {
            case 1:
                str2 = "ADD_ANOTHER";
                break;
            case 2:
                str2 = "CANCEL";
                break;
            case 3:
                str2 = "CLEAR";
                break;
            case 4:
                str2 = UniversalSwitchEvent.ACTION_MOVE_DONE;
                break;
            case 5:
                str2 = "NEXT";
                break;
            case 6:
                str2 = "OPT_IN";
                break;
            case 7:
                str2 = "SKIP";
                break;
            case 8:
                str2 = "STOP";
                break;
            default:
                str2 = "OTHER";
                break;
        }
        persistableBundle.putString(strConcat2, str2);
        persistableBundle.putInt(str.concat("_onClickCount"), this.f14107m);
        return persistableBundle;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        View.OnClickListener onClickListener = this.f14105k;
        if (onClickListener != null) {
            this.f14107m++;
            onClickListener.onClick(view);
        }
    }

    public b(String str, View.OnClickListener onClickListener, int i6) {
        this.f14103i = 0;
        this.f14107m = 0;
        this.f14102h = str;
        this.f14105k = onClickListener;
        this.f14101e = i6;
        this.f14104j = 0;
    }
}

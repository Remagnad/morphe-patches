package oa;

import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f18823j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f18824e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f18825h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ScreenGridViewModel f18826i;

    public o(Object obj, View view, TextView textView) {
        super(obj, view, 1);
        this.f18824e = textView;
    }

    public abstract void c(String str);

    public abstract void d(ScreenGridViewModel screenGridViewModel);
}

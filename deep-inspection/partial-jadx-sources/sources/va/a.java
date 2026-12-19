package va;

import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.SearchView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appspicker.presentation.AppsPickerVoiceSearch;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f24383q = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ConstraintLayout f24384e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f24385h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f24386i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearLayout f24387j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Button f24388k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Button f24389l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final SearchView f24390m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final TextView f24391n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final AppsPickerVoiceSearch f24392o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public AppsPickerViewModel f24393p;

    public a(Object obj, View view, ConstraintLayout constraintLayout, ImageView imageView, LinearLayout linearLayout, LinearLayout linearLayout2, Button button, Button button2, SearchView searchView, TextView textView, AppsPickerVoiceSearch appsPickerVoiceSearch) {
        super(obj, view, 0);
        this.f24384e = constraintLayout;
        this.f24385h = imageView;
        this.f24386i = linearLayout;
        this.f24387j = linearLayout2;
        this.f24388k = button;
        this.f24389l = button2;
        this.f24390m = searchView;
        this.f24391n = textView;
        this.f24392o = appsPickerVoiceSearch;
    }

    public abstract void c(AppsPickerViewModel appsPickerViewModel);
}

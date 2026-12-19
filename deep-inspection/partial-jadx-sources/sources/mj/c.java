package mj;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.SearchView;
import androidx.databinding.ViewDataBinding;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f17902e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SearchView f17903h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f17904i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final AppCompatSpinner f17905j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinearLayout f17906k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RelativeLayout f17907l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public AvailableListViewModel f17908m;

    public c(Object obj, View view, FrameLayout frameLayout, SearchView searchView, TextView textView, AppCompatSpinner appCompatSpinner, LinearLayout linearLayout, RelativeLayout relativeLayout) {
        super(obj, view, 2);
        this.f17902e = frameLayout;
        this.f17903h = searchView;
        this.f17904i = textView;
        this.f17905j = appCompatSpinner;
        this.f17906k = linearLayout;
        this.f17907l = relativeLayout;
    }

    public abstract void c(AvailableListViewModel availableListViewModel);
}

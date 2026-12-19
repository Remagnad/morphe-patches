package androidx.appcompat.widget;

import android.R;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class b4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f981a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f982b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ImageView f983c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ImageView f984d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f985e;

    public b4(View view) {
        this.f981a = (TextView) view.findViewById(R.id.text1);
        this.f982b = (TextView) view.findViewById(R.id.text2);
        this.f983c = (ImageView) view.findViewById(R.id.icon1);
        this.f984d = (ImageView) view.findViewById(R.id.icon2);
        this.f985e = (ImageView) view.findViewById(com.sec.android.app.launcher.R.id.edit_query);
    }
}

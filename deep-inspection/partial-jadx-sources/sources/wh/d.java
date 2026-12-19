package wh;

import android.net.Uri;
import android.view.View;
import android.widget.ImageView;
import android.widget.RadioButton;
import android.widget.TextView;
import androidx.picker.widget.g;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f25053a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final RadioButton f25054b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextView f25055c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ImageView f25056d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f25057e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f25058f;

    public d(View view, g gVar) {
        this.f25053a = view;
        this.f25054b = (RadioButton) view.findViewById(R.id.radio);
        this.f25055c = (TextView) view.findViewById(R.id.title_view);
        this.f25056d = (ImageView) view.findViewById(R.id.icon_image);
        this.f25057e = gVar;
    }

    public final void a(String str, th.d dVar, String str2) {
        String str3 = dVar.f23064a;
        TextView textView = this.f25055c;
        textView.setText(str3);
        ImageView imageView = this.f25056d;
        int i6 = dVar.f23065b;
        if (i6 > 0) {
            imageView.setImageURI(new Uri.Builder().scheme("android.resource").authority(str).appendPath(String.valueOf(i6)).build());
        } else {
            imageView.setImageURI(null);
        }
        this.f25053a.setOnClickListener(new v1.d(25, this, dVar));
        String str4 = dVar.f23066c;
        this.f25058f = str4;
        boolean zEquals = str2.equals(str4);
        textView.setSelected(zEquals);
        textView.setTypeface(null, zEquals ? 1 : 0);
        this.f25054b.setChecked(zEquals);
    }
}

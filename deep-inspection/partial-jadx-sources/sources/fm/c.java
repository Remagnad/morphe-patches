package fm;

import android.content.Intent;
import android.net.Uri;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j f11257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f11258h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Runnable f11259i;

    public c(j jVar, View view, androidx.activity.e eVar) {
        this.f11257e = jVar;
        this.f11258h = view;
        this.f11259i = eVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        this.f11258h.getContext().startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://play.google.com/store/apps/details?id=" + this.f11257e.f11293t)));
        this.f11259i.run();
    }
}

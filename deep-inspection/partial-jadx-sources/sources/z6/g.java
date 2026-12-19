package z6;

import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import com.google.android.material.tabs.TabLayout;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f26219a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Drawable f26220b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public CharSequence f26221c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public CharSequence f26222d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View f26224f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public TabLayout f26225g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i f26226h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f26228j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f26223e = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f26227i = -1;

    public final void a() {
        TabLayout tabLayout = this.f26225g;
        if (tabLayout == null) {
            throw new IllegalArgumentException("Tab not attached to a TabLayout");
        }
        tabLayout.q(this, true);
    }

    public final void b(CharSequence charSequence) {
        if (TextUtils.isEmpty(this.f26222d) && !TextUtils.isEmpty(charSequence)) {
            this.f26226h.setContentDescription(charSequence);
        }
        this.f26221c = charSequence;
        i iVar = this.f26226h;
        if (iVar != null) {
            iVar.f();
        }
    }
}

package g9;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ShortcutDataSource;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f9.p1 f11675a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f9.l0 f11676b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f9.b2 f11677c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ShortcutDataSource f11678d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f11679e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f11680f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f11681g;

    @Inject
    public c(f9.p1 p1Var, f9.l0 l0Var, f9.b2 b2Var, ShortcutDataSource shortcutDataSource) {
        gi.k.m(p1Var, "searchableManager");
        gi.k.m(l0Var, "netflixManager");
        gi.k.m(b2Var, "spotifyRecommendManager");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        this.f11675a = p1Var;
        this.f11676b = l0Var;
        this.f11677c = b2Var;
        this.f11678d = shortcutDataSource;
        this.f11679e = "com.iloen.melon";
        this.f11680f = "com.spotify.music";
        this.f11681g = "com.netflix.mediaclient";
    }

    public final f0 a(String str, String str2) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(str2, "keyword");
        boolean zD = gi.k.d(str, this.f11681g);
        f9.p1 p1Var = this.f11675a;
        if (zD) {
            if (p1Var.isEnabled("com.netflix.mediaclient")) {
                return new l(str2, this.f11676b);
            }
            return null;
        }
        if (gi.k.d(str, this.f11680f)) {
            if (p1Var.isEnabled("com.spotify.music/")) {
                return new t(str2, this.f11677c);
            }
            return null;
        }
        if (gi.k.d(str, this.f11679e) && p1Var.isEnabled("com.iloen.melon/")) {
            return new g(str2);
        }
        return null;
    }
}

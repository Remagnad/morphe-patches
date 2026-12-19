package j;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.AssetManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.view.LayoutInflater;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ContextWrapper {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static Configuration f14646f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f14647a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Resources.Theme f14648b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public LayoutInflater f14649c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Configuration f14650d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Resources f14651e;

    public f(Context context, int i6) {
        super(context);
        this.f14647a = i6;
    }

    public final void a(Configuration configuration) {
        if (this.f14651e != null) {
            throw new IllegalStateException("getResources() or getAssets() has already been called");
        }
        if (this.f14650d != null) {
            throw new IllegalStateException("Override configuration has already been set");
        }
        this.f14650d = new Configuration(configuration);
    }

    @Override // android.content.ContextWrapper
    public final void attachBaseContext(Context context) {
        super.attachBaseContext(context);
    }

    public final void b() {
        if (this.f14648b == null) {
            this.f14648b = getResources().newTheme();
            Resources.Theme theme = getBaseContext().getTheme();
            if (theme != null) {
                this.f14648b.setTo(theme);
            }
        }
        this.f14648b.applyStyle(this.f14647a, true);
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final AssetManager getAssets() {
        return getResources().getAssets();
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002c  */
    @Override // android.content.ContextWrapper, android.content.Context
    public final Resources getResources() {
        if (this.f14651e == null) {
            Configuration configuration = this.f14650d;
            if (configuration == null) {
                this.f14651e = super.getResources();
            } else {
                if (f14646f == null) {
                    Configuration configuration2 = new Configuration();
                    configuration2.fontScale = 0.0f;
                    f14646f = configuration2;
                }
                if (configuration.equals(f14646f)) {
                    this.f14651e = super.getResources();
                } else {
                    this.f14651e = e.a(this, this.f14650d).getResources();
                }
            }
        }
        return this.f14651e;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final Object getSystemService(String str) {
        if (!"layout_inflater".equals(str)) {
            return getBaseContext().getSystemService(str);
        }
        if (this.f14649c == null) {
            this.f14649c = LayoutInflater.from(getBaseContext()).cloneInContext(this);
        }
        return this.f14649c;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final Resources.Theme getTheme() {
        Resources.Theme theme = this.f14648b;
        if (theme != null) {
            return theme;
        }
        if (this.f14647a == 0) {
            this.f14647a = 2132018071;
        }
        b();
        return this.f14648b;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final void setTheme(int i6) {
        if (this.f14647a != i6) {
            this.f14647a = i6;
            b();
        }
    }
}

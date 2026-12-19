package k;

import android.R;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.ActionProvider;
import android.view.ContextMenu;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes.dex */
public final class a implements t0.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public CharSequence f15859a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public CharSequence f15860b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Intent f15861c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public char f15862d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public char f15864f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Drawable f15866h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f15867i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f15868j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f15869k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15863e = AppTransitionParams.TransitionParams.FLAG_SCALE;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f15865g = AppTransitionParams.TransitionParams.FLAG_SCALE;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ColorStateList f15870l = null;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public PorterDuff.Mode f15871m = null;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f15872n = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f15873o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f15874p = 16;

    public a(Context context, CharSequence charSequence) {
        this.f15867i = context;
        this.f15859a = charSequence;
    }

    @Override // t0.b
    public final t0.b a(o oVar) {
        throw new UnsupportedOperationException();
    }

    @Override // t0.b
    public final o b() {
        return null;
    }

    public final void c() {
        Drawable drawable = this.f15866h;
        if (drawable != null) {
            if (this.f15872n || this.f15873o) {
                this.f15866h = drawable;
                Drawable drawableMutate = drawable.mutate();
                this.f15866h = drawableMutate;
                if (this.f15872n) {
                    s0.b.h(drawableMutate, this.f15870l);
                }
                if (this.f15873o) {
                    s0.b.i(this.f15866h, this.f15871m);
                }
            }
        }
    }

    @Override // android.view.MenuItem
    public final boolean collapseActionView() {
        return false;
    }

    @Override // android.view.MenuItem
    public final boolean expandActionView() {
        return false;
    }

    @Override // android.view.MenuItem
    public final ActionProvider getActionProvider() {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final View getActionView() {
        return null;
    }

    @Override // t0.b, android.view.MenuItem
    public final int getAlphabeticModifiers() {
        return this.f15865g;
    }

    @Override // android.view.MenuItem
    public final char getAlphabeticShortcut() {
        return this.f15864f;
    }

    @Override // t0.b, android.view.MenuItem
    public final CharSequence getContentDescription() {
        return this.f15868j;
    }

    @Override // android.view.MenuItem
    public final int getGroupId() {
        return 0;
    }

    @Override // android.view.MenuItem
    public final Drawable getIcon() {
        return this.f15866h;
    }

    @Override // t0.b, android.view.MenuItem
    public final ColorStateList getIconTintList() {
        return this.f15870l;
    }

    @Override // t0.b, android.view.MenuItem
    public final PorterDuff.Mode getIconTintMode() {
        return this.f15871m;
    }

    @Override // android.view.MenuItem
    public final Intent getIntent() {
        return this.f15861c;
    }

    @Override // android.view.MenuItem
    public final int getItemId() {
        return R.id.home;
    }

    @Override // android.view.MenuItem
    public final ContextMenu.ContextMenuInfo getMenuInfo() {
        return null;
    }

    @Override // t0.b, android.view.MenuItem
    public final int getNumericModifiers() {
        return this.f15863e;
    }

    @Override // android.view.MenuItem
    public final char getNumericShortcut() {
        return this.f15862d;
    }

    @Override // android.view.MenuItem
    public final int getOrder() {
        return 0;
    }

    @Override // android.view.MenuItem
    public final SubMenu getSubMenu() {
        return null;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitle() {
        return this.f15859a;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitleCondensed() {
        CharSequence charSequence = this.f15860b;
        return charSequence != null ? charSequence : this.f15859a;
    }

    @Override // t0.b, android.view.MenuItem
    public final CharSequence getTooltipText() {
        return this.f15869k;
    }

    @Override // android.view.MenuItem
    public final boolean hasSubMenu() {
        return false;
    }

    @Override // android.view.MenuItem
    public final boolean isActionViewExpanded() {
        return false;
    }

    @Override // android.view.MenuItem
    public final boolean isCheckable() {
        return (this.f15874p & 1) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isChecked() {
        return (this.f15874p & 2) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isEnabled() {
        return (this.f15874p & 16) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isVisible() {
        return (this.f15874p & 8) == 0;
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionProvider(ActionProvider actionProvider) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(View view) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c3) {
        this.f15864f = Character.toLowerCase(c3);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setCheckable(boolean z2) {
        this.f15874p = (z2 ? 1 : 0) | (this.f15874p & (-2));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setChecked(boolean z2) {
        this.f15874p = (z2 ? 2 : 0) | (this.f15874p & (-3));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setContentDescription(CharSequence charSequence) {
        this.f15868j = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setEnabled(boolean z2) {
        this.f15874p = (z2 ? 16 : 0) | (this.f15874p & (-17));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(Drawable drawable) {
        this.f15866h = drawable;
        c();
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setIconTintList(ColorStateList colorStateList) {
        this.f15870l = colorStateList;
        this.f15872n = true;
        c();
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setIconTintMode(PorterDuff.Mode mode) {
        this.f15871m = mode;
        this.f15873o = true;
        c();
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIntent(Intent intent) {
        this.f15861c = intent;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setNumericShortcut(char c3) {
        this.f15862d = c3;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnActionExpandListener(MenuItem.OnActionExpandListener onActionExpandListener) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnMenuItemClickListener(MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setShortcut(char c3, char c7) {
        this.f15862d = c3;
        this.f15864f = Character.toLowerCase(c7);
        return this;
    }

    @Override // android.view.MenuItem
    public final void setShowAsAction(int i6) {
    }

    @Override // android.view.MenuItem
    public final MenuItem setShowAsActionFlags(int i6) {
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(CharSequence charSequence) {
        this.f15859a = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitleCondensed(CharSequence charSequence) {
        this.f15860b = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTooltipText(CharSequence charSequence) {
        this.f15869k = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setVisible(boolean z2) {
        this.f15874p = (this.f15874p & 8) | (z2 ? 0 : 8);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(int i6) {
        throw new UnsupportedOperationException();
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c3, int i6) {
        this.f15864f = Character.toLowerCase(c3);
        this.f15865g = KeyEvent.normalizeMetaState(i6);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final t0.b setContentDescription(CharSequence charSequence) {
        this.f15868j = charSequence;
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setNumericShortcut(char c3, int i6) {
        this.f15862d = c3;
        this.f15863e = KeyEvent.normalizeMetaState(i6);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(int i6) {
        this.f15859a = this.f15867i.getResources().getString(i6);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final t0.b setTooltipText(CharSequence charSequence) {
        this.f15869k = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(int i6) {
        Object obj = n0.g.f17990a;
        this.f15866h = o0.b.b(this.f15867i, i6);
        c();
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setShortcut(char c3, char c7, int i6, int i10) {
        this.f15862d = c3;
        this.f15863e = KeyEvent.normalizeMetaState(i6);
        this.f15864f = Character.toLowerCase(c7);
        this.f15865g = KeyEvent.normalizeMetaState(i10);
        return this;
    }
}

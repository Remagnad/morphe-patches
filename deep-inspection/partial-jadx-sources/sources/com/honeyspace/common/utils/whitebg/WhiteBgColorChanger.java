package com.honeyspace.common.utils.whitebg;

import android.content.Context;
import android.content.res.Resources;
import android.view.View;
import android.view.WindowInsetsController;
import com.honeyspace.common.R;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ThemeItem;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Optional;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import mm.n;
import u4.p0;
import um.c;

/* JADX INFO: loaded from: classes.dex */
@HoneySpaceScoped
public final class WhiteBgColorChanger implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int EXTENSION_APPEARANCE_GRAY_STATUS_BARS = 32768;
    private final Context appContext;
    private final OpenThemeDataSource openThemeDataSource;
    private final String tag;
    private final TextColorAttr textColorAttr;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class TextColorAttr {
        private int shadowColor;
        private float shadowDy;
        private float shadowRadius;
        private int textColor = -1;

        public final void copyToStyle(IconStyle iconStyle) {
            k.m(iconStyle, "style");
            iconStyle.setTextColor(this.textColor);
            iconStyle.setShadowColor(this.shadowColor);
            iconStyle.setShadowDy(this.shadowDy);
            iconStyle.setShadowRadius(this.shadowRadius);
        }

        public final int getShadowColor() {
            return this.shadowColor;
        }

        public final float getShadowDy() {
            return this.shadowDy;
        }

        public final float getShadowRadius() {
            return this.shadowRadius;
        }

        public final int getTextColor() {
            return this.textColor;
        }

        public final void setShadowColor(int i6) {
            this.shadowColor = i6;
        }

        public final void setShadowDy(float f10) {
            this.shadowDy = f10;
        }

        public final void setShadowRadius(float f10) {
            this.shadowRadius = f10;
        }

        public final void setTextColor(int i6) {
            this.textColor = i6;
        }

        public final void setUp(Context context, boolean z2, boolean z3, OpenThemeDataSource openThemeDataSource) {
            k.m(context, "context");
            k.m(openThemeDataSource, "openThemeDataSource");
            Resources resources = context.getResources();
            if (!z3 || openThemeDataSource.isDefaultTheme()) {
                k.l(resources, "res");
                setUpDarkColor(context, z2, resources);
            } else {
                this.shadowRadius = resources.getInteger(R.integer.text_shadow_radius);
                this.shadowDy = resources.getInteger(R.integer.text_shadow_dy);
                this.shadowColor = openThemeDataSource.loadColor(ThemeItem.TEXT_SHADOW_COLOR);
                this.textColor = openThemeDataSource.loadColor(ThemeItem.HOME_TITLE_COLOR);
            }
        }

        public final void setUpDarkColor(Context context, boolean z2, Resources resources) {
            k.m(context, "context");
            k.m(resources, "res");
            this.textColor = z2 ? context.getColor(R.color.text_dark_color) : context.getColor(R.color.text_color);
            this.shadowRadius = resources.getInteger(R.integer.text_shadow_radius);
            this.shadowDy = resources.getInteger(R.integer.text_shadow_dy);
            this.shadowColor = context.getColor(R.color.text_shadow_color);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.whitebg.WhiteBgColorChanger$addColorFlag$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements c {
        final /* synthetic */ int $flag;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6) {
            super(1);
            this.$flag = i6;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((WindowInsetsController) obj);
            return n.f17980a;
        }

        public final void invoke(WindowInsetsController windowInsetsController) {
            k.m(windowInsetsController, "it");
            int i6 = this.$flag;
            windowInsetsController.setSystemBarsAppearance(i6, i6);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.whitebg.WhiteBgColorChanger$removeColorFlag$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01501 extends kotlin.jvm.internal.k implements c {
        final /* synthetic */ int $flag;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01501(int i6) {
            super(1);
            this.$flag = i6;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((WindowInsetsController) obj);
            return n.f17980a;
        }

        public final void invoke(WindowInsetsController windowInsetsController) {
            k.m(windowInsetsController, "it");
            windowInsetsController.setSystemBarsAppearance(0, this.$flag);
        }
    }

    @Inject
    public WhiteBgColorChanger(@ApplicationContext Context context, OpenThemeDataSource openThemeDataSource) {
        k.m(context, "appContext");
        k.m(openThemeDataSource, "openThemeDataSource");
        this.appContext = context;
        this.openThemeDataSource = openThemeDataSource;
        this.tag = "WhiteBgColorChanger";
        this.textColorAttr = new TextColorAttr();
    }

    private final void addColorFlag(View view, int i6) {
        Optional.ofNullable(view.getWindowInsetsController()).ifPresent(new p0(2, new AnonymousClass1(i6)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addColorFlag$lambda$0(c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        cVar.invoke(obj);
    }

    private final void removeColorFlag(View view, int i6) {
        Optional.ofNullable(view.getWindowInsetsController()).ifPresent(new p0(1, new C01501(i6)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void removeColorFlag$lambda$1(c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        cVar.invoke(obj);
    }

    public final void changeNavigationBarColor(View view, boolean z2) {
        k.m(view, "decorView");
        LogTagBuildersKt.info(this, "changeNavigationBarColor, view = " + view + ", " + z2);
        if (z2) {
            addColorFlag(view, 16);
        } else {
            removeColorFlag(view, 16);
        }
    }

    public final void changeStatusBarColor(View view, boolean z2, boolean z3) {
        k.m(view, "decorView");
        LogTagBuildersKt.info(this, "changeStatusBarColor, view = " + view + ", " + z2);
        if (z2) {
            removeColorFlag(view, 32768);
            addColorFlag(view, 8);
        } else if (z3) {
            removeColorFlag(view, 8);
            addColorFlag(view, 32768);
        } else {
            removeColorFlag(view, 8);
            removeColorFlag(view, 32768);
        }
    }

    public final void changeTextColor(IconStyle iconStyle, boolean z2, boolean z3) {
        k.m(iconStyle, "style");
        LogTagBuildersKt.info(this, "changeTextColor, " + z2);
        this.textColorAttr.setUp(this.appContext, z2, z3, this.openThemeDataSource);
        this.textColorAttr.copyToStyle(iconStyle);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}

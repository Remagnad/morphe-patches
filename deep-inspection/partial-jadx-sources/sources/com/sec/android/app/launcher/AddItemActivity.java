package com.sec.android.app.launcher;

import android.app.ActivityOptions;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ClipData;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.UserHandle;
import android.util.Size;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RemoteViews;
import android.widget.TextView;
import android.widget.Toast;
import androidx.lifecycle.LifecycleOwnerKt;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.PinItemRequestHolder;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans;
import com.honeyspace.ui.common.widget.WidgetManagerHelper;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.common.widget.WidgetSpanUtil;
import com.sec.android.app.launcher.AddItemActivity;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import gl.a0;
import gl.b;
import gl.e;
import gl.f;
import gl.g;
import java.util.Arrays;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.StateFlow;
import mm.j;
import ob.a;
import w8.h;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AddItemActivity extends a0 implements LogTag {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final /* synthetic */ int f8107y = 0;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public h f8109k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public LauncherApps.PinItemRequest f8110l;

    @Inject
    public SALogging saLogging;

    @Inject
    public SamsungWidgetSupportedSpans samsungWidgetSupportedSpans;

    @Inject
    public ShortcutDataSource shortcutDataSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f8108j = "AddItemActivity";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f8111m = k.G(new b(this));

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f8112n = k.G(new e(this, 6));

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j f8113o = k.G(new e(this, 4));

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j f8114p = k.G(new e(this, 9));

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final j f8115q = k.G(new e(this, 8));

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j f8116r = k.G(new e(this, 5));

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final j f8117s = k.G(new e(this, 1));

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final j f8118t = k.G(new e(this, 0));

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final j f8119u = k.G(new e(this, 7));

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final j f8120v = k.G(new e(this, 3));
    public final j w = k.G(new e(this, 2));

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f8121x = "";

    public static boolean h(AddItemActivity addItemActivity, AppWidgetProviderInfo appWidgetProviderInfo, View view, View view2) {
        k.m(addItemActivity, "this$0");
        k.m(appWidgetProviderInfo, "$providerInfo");
        k.m(view, "$widgetPreview");
        if (((CommonSettingsDataSource) addItemActivity.f8117s.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            addItemActivity.q();
            addItemActivity.finish();
            return false;
        }
        ClipData clipData = new ClipData(ClipDataHelper.ADD_WIDGET_LABEL, new String[]{appWidgetProviderInfo.provider.flattenToShortString() + ";" + addItemActivity.m(appWidgetProviderInfo)[0] + ";" + addItemActivity.m(appWidgetProviderInfo)[1] + ";" + appWidgetProviderInfo.getProfile().semGetIdentifier()}, new ClipData.Item(""));
        a aVar = new a(view, 4);
        ((ClipDataHelper) addItemActivity.f8118t.getValue()).setClipDataView(view2);
        k.l(view2, "it");
        addItemActivity.r(view2, clipData, aVar);
        addItemActivity.n(true);
        return true;
    }

    public static final g j(AddItemActivity addItemActivity) {
        return (g) addItemActivity.f8111m.getValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8108j;
    }

    public final void i(Bundle bundle) {
        LauncherApps.PinItemRequest pinItemRequest = this.f8110l;
        if (pinItemRequest != null) {
            int requestType = pinItemRequest.getRequestType();
            j jVar = this.f8119u;
            if (requestType != 1) {
                ((PinItemRequestHolder) jVar.getValue()).acceptRequest(bundle);
                return;
            }
            ShortcutDataSource shortcutDataSource = this.shortcutDataSource;
            if (shortcutDataSource == null) {
                k.Z("shortcutDataSource");
                throw null;
            }
            shortcutDataSource.addShortcutInfo(pinItemRequest.getShortcutInfo());
            ShortcutDataSource shortcutDataSource2 = this.shortcutDataSource;
            if (shortcutDataSource2 == null) {
                k.Z("shortcutDataSource");
                throw null;
            }
            shortcutDataSource2.setPendingShortcutInfo(pinItemRequest.getShortcutInfo());
            LogTagBuildersKt.info(this, "Add shortcut info: " + pinItemRequest.getShortcutInfo());
            PinItemRequestHolder.acceptRequest$default((PinItemRequestHolder) jVar.getValue(), null, 1, null);
        }
    }

    public final PreferenceDataSource k() {
        return (PreferenceDataSource) this.f8115q.getValue();
    }

    public final Intent l(ShortcutInfo shortcutInfo) {
        Intent component = new Intent("android.intent.action.MAIN").addCategory(ShortcutKey.INTENT_CATEGORY).setPackage(shortcutInfo.getPackage()).setFlags(270532608).putExtra("shortcut_id", shortcutInfo.getId()).putExtra("userid", shortcutInfo.getUserHandle().semGetIdentifier()).setComponent(shortcutInfo.getActivity());
        k.l(component, "Intent(Intent.ACTION_MAI…nt(shortcutInfo.activity)");
        return component;
    }

    public final int[] m(AppWidgetProviderInfo appWidgetProviderInfo) {
        StateFlow<Integer> workspaceCellYForCover;
        StateFlow<Integer> workspaceCellXForCover;
        j jVar = this.w;
        DisplayType currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default((CoverSyncHelper) jVar.getValue(), false, 1, null);
        DisplayType displayType = DisplayType.COVER;
        int iIntValue = (currentDisplay$default != displayType || (workspaceCellXForCover = k().getWorkspaceCellXForCover()) == null) ? k().getWorkspaceCellX().getValue().intValue() : workspaceCellXForCover.getValue().intValue();
        int iIntValue2 = (CoverSyncHelper.getCurrentDisplay$default((CoverSyncHelper) jVar.getValue(), false, 1, null) != displayType || (workspaceCellYForCover = k().getWorkspaceCellYForCover()) == null) ? k().getWorkspaceCellY().getValue().intValue() : workspaceCellYForCover.getValue().intValue();
        SamsungWidgetSupportedSpans samsungWidgetSupportedSpans = this.samsungWidgetSupportedSpans;
        if (samsungWidgetSupportedSpans == null) {
            k.Z("samsungWidgetSupportedSpans");
            throw null;
        }
        samsungWidgetSupportedSpans.loadSupportedSpans(this, appWidgetProviderInfo, new Point(iIntValue, iIntValue2));
        int[] span = WidgetSpanUtil.INSTANCE.getSpan(this, appWidgetProviderInfo.minWidth, appWidgetProviderInfo.minHeight, new Point(iIntValue, iIntValue2), false);
        int i6 = span[0];
        int i10 = span[1];
        int i11 = appWidgetProviderInfo.targetCellWidth;
        int i12 = appWidgetProviderInfo.targetCellHeight;
        if (i6 <= i11 && i11 <= iIntValue) {
            if (i10 <= i12 && i12 <= iIntValue2) {
                int[] iArr = new int[2];
                if (iIntValue > i11) {
                    iIntValue = i11;
                }
                iArr[0] = iIntValue;
                if (iIntValue2 > i12) {
                    iIntValue2 = i12;
                }
                iArr[1] = iIntValue2;
                return iArr;
            }
        }
        int[] iArr2 = new int[2];
        if (iIntValue > i6) {
            iIntValue = i6;
        }
        iArr2[0] = iIntValue;
        if (iIntValue2 > i10) {
            iIntValue2 = i10;
        }
        iArr2[1] = iIntValue2;
        return iArr2;
    }

    public final void n(boolean z2) {
        SALogging sALogging = this.saLogging;
        if (sALogging == null) {
            k.Z("saLogging");
            throw null;
        }
        LauncherApps.PinItemRequest pinItemRequest = this.f8110l;
        SALogging.insertEventLog$default(sALogging, this, pinItemRequest != null && pinItemRequest.getRequestType() == 1 ? SALogging.Constants.Screen.HOME_ADD_SHORTCUT : SALogging.Constants.Screen.HOME_ADD_WIDGET, SALogging.Constants.Event.HOW_PIN_SHORTCUT, z2 ? 1 : 2, null, null, 48, null);
    }

    public final void o(Button button) {
        float f10 = getApplicationContext().getResources().getConfiguration().fontScale;
        float textSize = button.getTextSize() / getApplicationContext().getResources().getDisplayMetrics().scaledDensity;
        if (f10 > 1.2f) {
            f10 = 1.2f;
        }
        button.setTextSize(1, textSize * f10);
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        ShortcutInfo shortcutInfo;
        LauncherApps.PinItemRequest pinItemRequest;
        AppWidgetProviderInfo appWidgetProviderInfo;
        Drawable drawableLoadPreviewImage;
        RemoteViews remoteViews;
        Object obj;
        Bundle extras;
        super.onCreate(bundle);
        LauncherApps.PinItemRequest pinItemRequest2 = (LauncherApps.PinItemRequest) getIntent().getParcelableExtra("android.content.pm.extra.PIN_ITEM_REQUEST", LauncherApps.PinItemRequest.class);
        this.f8110l = pinItemRequest2;
        final int i6 = 0;
        final int i10 = 1;
        if (pinItemRequest2 == null) {
            finish();
            return;
        }
        LogTagBuildersKt.info(this, "onCreate");
        ((PinItemRequestHolder) this.f8119u.getValue()).setRequest(this.f8110l);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.gravity = 80;
        int i11 = getResources().getDisplayMetrics().widthPixels;
        attributes.width = ((int) (((float) i11) / (((float) getResources().getDisplayMetrics().densityDpi) / ((float) 160)))) <= 479 ? (int) getResources().getFraction(R.fraction.add_item_activity_min_width, i11, 1) : getResources().getDimensionPixelSize(R.dimen.add_item_activity_min_width);
        getWindow().setAttributes(attributes);
        this.f8109k = h.e(getLayoutInflater());
        LauncherApps.PinItemRequest pinItemRequest3 = this.f8110l;
        if (pinItemRequest3 != null) {
            int requestType = pinItemRequest3.getRequestType();
            if (requestType == 1) {
                LauncherApps.PinItemRequest pinItemRequest4 = this.f8110l;
                if (pinItemRequest4 != null && (shortcutInfo = pinItemRequest4.getShortcutInfo()) != null) {
                    int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.app_icon_size);
                    this.f8121x = String.valueOf(shortcutInfo.getShortLabel());
                    IconView iconView = new IconView(this, null);
                    Resources resources = iconView.getResources();
                    ShortcutDataSource shortcutDataSource = this.shortcutDataSource;
                    if (shortcutDataSource == null) {
                        k.Z("shortcutDataSource");
                        throw null;
                    }
                    iconView.setIcon(new BitmapDrawable(resources, shortcutDataSource.getShortcutIcon(shortcutInfo)));
                    iconView.setLayoutParams(new LinearLayout.LayoutParams(dimensionPixelSize, dimensionPixelSize));
                    iconView.setIconStyle(new IconStyle(iconView.getResources().getDimensionPixelSize(R.dimen.app_icon_size), true, 0, 0, 0, 0, 0.0f, true, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32636, null));
                    iconView.setLabel(this.f8121x);
                    h hVar = this.f8109k;
                    if (hVar == null) {
                        k.Z("binding");
                        throw null;
                    }
                    ((LinearLayout) hVar.f24858l).addView(iconView);
                    p(1, 1, this.f8121x);
                    iconView.setOnLongClickListener(new com.honeyspace.ui.common.quickoption.b(this, iconView, shortcutInfo, 3));
                }
            } else if (requestType == 2 && (pinItemRequest = this.f8110l) != null && (appWidgetProviderInfo = pinItemRequest.getAppWidgetProviderInfo(this)) != null) {
                if ((appWidgetProviderInfo.previewLayout != 0) || appWidgetProviderInfo.previewImage == 0) {
                    drawableLoadPreviewImage = null;
                } else {
                    try {
                        drawableLoadPreviewImage = appWidgetProviderInfo.loadPreviewImage(this, 0);
                    } catch (OutOfMemoryError unused) {
                        drawableLoadPreviewImage = null;
                    }
                }
                if (drawableLoadPreviewImage != null) {
                    ImageView imageView = new ImageView(this);
                    imageView.setImageDrawable(drawableLoadPreviewImage);
                    h hVar2 = this.f8109k;
                    if (hVar2 == null) {
                        k.Z("binding");
                        throw null;
                    }
                    ((LinearLayout) hVar2.f24858l).addView(imageView);
                    obj = imageView;
                } else {
                    f fVar = new f(this);
                    appWidgetProviderInfo.initialLayout = appWidgetProviderInfo.previewLayout;
                    LauncherApps.PinItemRequest pinItemRequest5 = this.f8110l;
                    if (pinItemRequest5 == null || (extras = pinItemRequest5.getExtras()) == null || !(extras.get("appWidgetPreview") instanceof RemoteViews)) {
                        remoteViews = null;
                    } else {
                        Object obj2 = extras.get("appWidgetPreview");
                        k.k(obj2, "null cannot be cast to non-null type android.widget.RemoteViews");
                        remoteViews = (RemoteViews) obj2;
                    }
                    fVar.setAppWidget(-1, appWidgetProviderInfo);
                    fVar.updateAppWidget(remoteViews);
                    fVar.setClipToPadding(false);
                    fVar.setClipChildren(false);
                    h hVar3 = this.f8109k;
                    if (hVar3 == null) {
                        k.Z("binding");
                        throw null;
                    }
                    ((LinearLayout) hVar3.f24858l).addView(fVar);
                    j jVar = this.f8114p;
                    Point workspaceScreenSize = ((WidgetSizeUtil) jVar.getValue()).getWorkspaceScreenSize();
                    WidgetSizeUtil.Companion companion = WidgetSizeUtil.Companion;
                    if (k.d(workspaceScreenSize, companion.getEMPTY_SIZE())) {
                        LogTagBuildersKt.info(fVar, "Workspace is not loaded. Use maximum screen size in AddItemActivity.");
                        int i12 = fVar.getContext().getResources().getConfiguration().densityDpi / 160;
                        workspaceScreenSize = new Point(fVar.getContext().getResources().getConfiguration().screenWidthDp * i12, fVar.getContext().getResources().getConfiguration().screenHeightDp * i12);
                    }
                    Size widgetSizePx$default = WidgetSizeUtil.getWidgetSizePx$default((WidgetSizeUtil) jVar.getValue(), m(appWidgetProviderInfo)[0], m(appWidgetProviderInfo)[1], workspaceScreenSize, companion.getEMPTY_SIZE(), false, 16, null);
                    if (fVar.getLayoutParams() != null) {
                        int width = widgetSizePx$default.getWidth();
                        int dimensionPixelSize2 = getWindow().getAttributes().width - getResources().getDimensionPixelSize(R.dimen.add_item_activity_dialog_padding);
                        h hVar4 = this.f8109k;
                        if (hVar4 == null) {
                            k.Z("binding");
                            throw null;
                        }
                        LinearLayout linearLayout = (LinearLayout) hVar4.f24858l;
                        k.l(linearLayout, "binding.itemContainer");
                        ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
                        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
                        int i13 = dimensionPixelSize2 - (marginLayoutParams != null ? marginLayoutParams.leftMargin : 0);
                        h hVar5 = this.f8109k;
                        if (hVar5 == null) {
                            k.Z("binding");
                            throw null;
                        }
                        LinearLayout linearLayout2 = (LinearLayout) hVar5.f24858l;
                        k.l(linearLayout2, "binding.itemContainer");
                        ViewGroup.LayoutParams layoutParams2 = linearLayout2.getLayoutParams();
                        ViewGroup.MarginLayoutParams marginLayoutParams2 = layoutParams2 instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams2 : null;
                        int i14 = i13 - (marginLayoutParams2 != null ? marginLayoutParams2.rightMargin : 0);
                        h hVar6 = this.f8109k;
                        if (hVar6 == null) {
                            k.Z("binding");
                            throw null;
                        }
                        int paddingLeft = i14 - ((LinearLayout) hVar6.f24858l).getPaddingLeft();
                        h hVar7 = this.f8109k;
                        if (hVar7 == null) {
                            k.Z("binding");
                            throw null;
                        }
                        int paddingRight = paddingLeft - ((LinearLayout) hVar7.f24858l).getPaddingRight();
                        float f10 = paddingRight < width ? paddingRight / width : 1.0f;
                        int width2 = (int) (widgetSizePx$default.getWidth() * f10);
                        int height = (int) (widgetSizePx$default.getHeight() * f10);
                        fVar.getLayoutParams().width = width2;
                        fVar.getLayoutParams().height = height;
                        View childAt = fVar.getChildAt(0);
                        if (childAt != null) {
                            int dimensionPixelSize3 = fVar.getResources().getDimensionPixelSize(R.dimen.app_widget_host_view_padding) * 2;
                            int i15 = width2 - dimensionPixelSize3;
                            int i16 = height - dimensionPixelSize3;
                            if (i15 >= 0 && childAt.getLayoutParams().width >= 0 && i16 >= 0 && childAt.getLayoutParams().height >= 0) {
                                float f11 = i15 / childAt.getLayoutParams().width;
                                float f12 = i16 / childAt.getLayoutParams().height;
                                if (f11 > f12) {
                                    f11 = f12;
                                }
                                float f13 = 1.0f > f11 ? f11 : 1.0f;
                                childAt.setScaleX(f13);
                                childAt.setScaleY(f13);
                            }
                        }
                    }
                    obj = fVar;
                }
                h hVar8 = this.f8109k;
                if (hVar8 == null) {
                    k.Z("binding");
                    throw null;
                }
                ((LinearLayout) hVar8.f24858l).setOnLongClickListener(new com.honeyspace.ui.common.quickoption.b(this, appWidgetProviderInfo, obj, 4));
                String strLoadLabel = appWidgetProviderInfo.loadLabel(getPackageManager());
                k.l(strLoadLabel, "providerInfo.loadLabel(packageManager)");
                this.f8121x = strLoadLabel;
                p(m(appWidgetProviderInfo)[0], m(appWidgetProviderInfo)[1], strLoadLabel);
            }
            h hVar9 = this.f8109k;
            if (hVar9 == null) {
                k.Z("binding");
                throw null;
            }
            Button button = (Button) hVar9.f24855i;
            k.l(button, "binding.addButton");
            o(button);
            h hVar10 = this.f8109k;
            if (hVar10 == null) {
                k.Z("binding");
                throw null;
            }
            Button button2 = (Button) hVar10.f24857k;
            k.l(button2, "binding.cancelButton");
            o(button2);
        }
        h hVar11 = this.f8109k;
        if (hVar11 == null) {
            k.Z("binding");
            throw null;
        }
        setContentView(hVar11.d());
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource == null) {
            k.Z("globalSettingsDataSource");
            throw null;
        }
        Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getBUTTON_BACKGROUND_ENABLED()).getValue();
        if (num == null || num.intValue() != 0) {
            h hVar12 = this.f8109k;
            if (hVar12 == null) {
                k.Z("binding");
                throw null;
            }
            ((Button) hVar12.f24855i).semSetButtonShapeEnabled(true);
            h hVar13 = this.f8109k;
            if (hVar13 == null) {
                k.Z("binding");
                throw null;
            }
            ((Button) hVar13.f24857k).semSetButtonShapeEnabled(true);
        }
        h hVar14 = this.f8109k;
        if (hVar14 == null) {
            k.Z("binding");
            throw null;
        }
        ((Button) hVar14.f24855i).setOnClickListener(new View.OnClickListener(this) { // from class: gl.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ AddItemActivity f12255h;

            {
                this.f12255h = this;
            }

            /* JADX WARN: Type inference fix 'apply assigned field type' failed
            java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
            	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
            	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
            	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
             */
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShortcutInfo shortcutInfo2;
                Bundle bundle2 = null;
                bundle2 = null;
                bundle2 = null;
                bundle2 = null;
                bundle2 = null;
                int i17 = i6;
                AddItemActivity addItemActivity = this.f12255h;
                switch (i17) {
                    case 0:
                        int i18 = AddItemActivity.f8107y;
                        gi.k.m(addItemActivity, "this$0");
                        if (((CommonSettingsDataSource) addItemActivity.f8117s.getValue()).getWorkspaceLock().getValue().booleanValue()) {
                            addItemActivity.q();
                        } else {
                            LauncherApps.PinItemRequest pinItemRequest6 = addItemActivity.f8110l;
                            Integer numValueOf = pinItemRequest6 != null ? Integer.valueOf(pinItemRequest6.getRequestType()) : null;
                            if (numValueOf != null && numValueOf.intValue() == 1) {
                                LauncherApps.PinItemRequest pinItemRequest7 = addItemActivity.f8110l;
                                if (pinItemRequest7 != null && (shortcutInfo2 = pinItemRequest7.getShortcutInfo()) != null) {
                                    CharSequence shortLabel = shortcutInfo2.getShortLabel();
                                    Intent intentL = addItemActivity.l(shortcutInfo2);
                                    UserHandle userHandle = shortcutInfo2.getUserHandle();
                                    Resources resources2 = addItemActivity.getResources();
                                    ShortcutDataSource shortcutDataSource2 = addItemActivity.shortcutDataSource;
                                    if (shortcutDataSource2 == null) {
                                        gi.k.Z("shortcutDataSource");
                                        throw null;
                                    }
                                    BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(addItemActivity), null, null, new c(addItemActivity, new BitmapDrawable(resources2, shortcutDataSource2.getShortcutIcon(shortcutInfo2)), shortLabel, intentL, userHandle, shortcutInfo2, null), 3, null);
                                    String string = addItemActivity.getResources().getString(R.string.added_on_home_screen);
                                    gi.k.l(string, "resources.getString(R.string.added_on_home_screen)");
                                    String strConcat = String.format(string, Arrays.copyOf(new Object[]{shortLabel}, 1));
                                    gi.k.l(strConcat, "format(format, *args)");
                                    if (addItemActivity.getResources().getConfiguration().getLayoutDirection() == 1) {
                                        strConcat = "\u200f".concat(strConcat);
                                    }
                                    Toast.makeText(addItemActivity, strConcat, 0).show();
                                }
                            } else if (numValueOf != null && numValueOf.intValue() == 2) {
                                LauncherApps.PinItemRequest pinItemRequest8 = addItemActivity.f8110l;
                                AppWidgetProviderInfo appWidgetProviderInfo2 = pinItemRequest8 != null ? pinItemRequest8.getAppWidgetProviderInfo(addItemActivity) : null;
                                if (appWidgetProviderInfo2 != null) {
                                    int iAllocateAppWidgetId = ((HoneyAppWidgetHost) addItemActivity.f8120v.getValue()).allocateAppWidgetId();
                                    int[] iArrM = addItemActivity.m(appWidgetProviderInfo2);
                                    Bundle widgetSizeOptions$default = WidgetSizeUtil.getWidgetSizeOptions$default((WidgetSizeUtil) addItemActivity.f8114p.getValue(), addItemActivity, iArrM[0], iArrM[1], null, null, null, 56, null);
                                    widgetSizeOptions$default.putInt("appWidgetId", iAllocateAppWidgetId);
                                    new WidgetManagerHelper(addItemActivity).bindAppWidgetIdIfAllowed(iAllocateAppWidgetId, appWidgetProviderInfo2, widgetSizeOptions$default);
                                    BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(addItemActivity), null, null, new d(addItemActivity, appWidgetProviderInfo2, iArrM, iAllocateAppWidgetId, null), 3, null);
                                    String string2 = addItemActivity.getResources().getString(R.string.widget_added_to_home_screen);
                                    gi.k.l(string2, "resources.getString(R.st…get_added_to_home_screen)");
                                    String str = String.format(string2, Arrays.copyOf(new Object[]{addItemActivity.f8121x}, 1));
                                    gi.k.l(str, "format(format, *args)");
                                    Toast.makeText(addItemActivity, str, 0).show();
                                    bundle2 = widgetSizeOptions$default;
                                }
                            }
                            addItemActivity.n(false);
                            addItemActivity.i(bundle2);
                        }
                        addItemActivity.finish();
                        return;
                    default:
                        int i19 = AddItemActivity.f8107y;
                        gi.k.m(addItemActivity, "this$0");
                        ((PinItemRequestHolder) addItemActivity.f8119u.getValue()).clearRequest();
                        SALogging sALogging = addItemActivity.saLogging;
                        if (sALogging == null) {
                            gi.k.Z("saLogging");
                            throw null;
                        }
                        LauncherApps.PinItemRequest pinItemRequest9 = addItemActivity.f8110l;
                        SALogging.insertEventLog$default(sALogging, addItemActivity, pinItemRequest9 != null && pinItemRequest9.getRequestType() == 1 ? SALogging.Constants.Screen.HOME_ADD_SHORTCUT : SALogging.Constants.Screen.HOME_ADD_WIDGET, SALogging.Constants.Event.CANCEL_PIN_SHORTCUT, 0L, null, null, 56, null);
                        addItemActivity.finish();
                        return;
                }
            }
        });
        h hVar15 = this.f8109k;
        if (hVar15 != null) {
            ((Button) hVar15.f24857k).setOnClickListener(new View.OnClickListener(this) { // from class: gl.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ AddItemActivity f12255h;

                {
                    this.f12255h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ShortcutInfo shortcutInfo2;
                    Bundle bundle2 = null;
                    bundle2 = null;
                    bundle2 = null;
                    bundle2 = null;
                    bundle2 = null;
                    int i17 = i10;
                    AddItemActivity addItemActivity = this.f12255h;
                    switch (i17) {
                        case 0:
                            int i18 = AddItemActivity.f8107y;
                            gi.k.m(addItemActivity, "this$0");
                            if (((CommonSettingsDataSource) addItemActivity.f8117s.getValue()).getWorkspaceLock().getValue().booleanValue()) {
                                addItemActivity.q();
                            } else {
                                LauncherApps.PinItemRequest pinItemRequest6 = addItemActivity.f8110l;
                                Integer numValueOf = pinItemRequest6 != null ? Integer.valueOf(pinItemRequest6.getRequestType()) : null;
                                if (numValueOf != null && numValueOf.intValue() == 1) {
                                    LauncherApps.PinItemRequest pinItemRequest7 = addItemActivity.f8110l;
                                    if (pinItemRequest7 != null && (shortcutInfo2 = pinItemRequest7.getShortcutInfo()) != null) {
                                        CharSequence shortLabel = shortcutInfo2.getShortLabel();
                                        Intent intentL = addItemActivity.l(shortcutInfo2);
                                        UserHandle userHandle = shortcutInfo2.getUserHandle();
                                        Resources resources2 = addItemActivity.getResources();
                                        ShortcutDataSource shortcutDataSource2 = addItemActivity.shortcutDataSource;
                                        if (shortcutDataSource2 == null) {
                                            gi.k.Z("shortcutDataSource");
                                            throw null;
                                        }
                                        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(addItemActivity), null, null, new c(addItemActivity, new BitmapDrawable(resources2, shortcutDataSource2.getShortcutIcon(shortcutInfo2)), shortLabel, intentL, userHandle, shortcutInfo2, null), 3, null);
                                        String string = addItemActivity.getResources().getString(R.string.added_on_home_screen);
                                        gi.k.l(string, "resources.getString(R.string.added_on_home_screen)");
                                        String strConcat = String.format(string, Arrays.copyOf(new Object[]{shortLabel}, 1));
                                        gi.k.l(strConcat, "format(format, *args)");
                                        if (addItemActivity.getResources().getConfiguration().getLayoutDirection() == 1) {
                                            strConcat = "\u200f".concat(strConcat);
                                        }
                                        Toast.makeText(addItemActivity, strConcat, 0).show();
                                    }
                                } else if (numValueOf != null && numValueOf.intValue() == 2) {
                                    LauncherApps.PinItemRequest pinItemRequest8 = addItemActivity.f8110l;
                                    AppWidgetProviderInfo appWidgetProviderInfo2 = pinItemRequest8 != null ? pinItemRequest8.getAppWidgetProviderInfo(addItemActivity) : null;
                                    if (appWidgetProviderInfo2 != null) {
                                        int iAllocateAppWidgetId = ((HoneyAppWidgetHost) addItemActivity.f8120v.getValue()).allocateAppWidgetId();
                                        int[] iArrM = addItemActivity.m(appWidgetProviderInfo2);
                                        Bundle widgetSizeOptions$default = WidgetSizeUtil.getWidgetSizeOptions$default((WidgetSizeUtil) addItemActivity.f8114p.getValue(), addItemActivity, iArrM[0], iArrM[1], null, null, null, 56, null);
                                        widgetSizeOptions$default.putInt("appWidgetId", iAllocateAppWidgetId);
                                        new WidgetManagerHelper(addItemActivity).bindAppWidgetIdIfAllowed(iAllocateAppWidgetId, appWidgetProviderInfo2, widgetSizeOptions$default);
                                        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(addItemActivity), null, null, new d(addItemActivity, appWidgetProviderInfo2, iArrM, iAllocateAppWidgetId, null), 3, null);
                                        String string2 = addItemActivity.getResources().getString(R.string.widget_added_to_home_screen);
                                        gi.k.l(string2, "resources.getString(R.st…get_added_to_home_screen)");
                                        String str = String.format(string2, Arrays.copyOf(new Object[]{addItemActivity.f8121x}, 1));
                                        gi.k.l(str, "format(format, *args)");
                                        Toast.makeText(addItemActivity, str, 0).show();
                                        bundle2 = widgetSizeOptions$default;
                                    }
                                }
                                addItemActivity.n(false);
                                addItemActivity.i(bundle2);
                            }
                            addItemActivity.finish();
                            return;
                        default:
                            int i19 = AddItemActivity.f8107y;
                            gi.k.m(addItemActivity, "this$0");
                            ((PinItemRequestHolder) addItemActivity.f8119u.getValue()).clearRequest();
                            SALogging sALogging = addItemActivity.saLogging;
                            if (sALogging == null) {
                                gi.k.Z("saLogging");
                                throw null;
                            }
                            LauncherApps.PinItemRequest pinItemRequest9 = addItemActivity.f8110l;
                            SALogging.insertEventLog$default(sALogging, addItemActivity, pinItemRequest9 != null && pinItemRequest9.getRequestType() == 1 ? SALogging.Constants.Screen.HOME_ADD_SHORTCUT : SALogging.Constants.Screen.HOME_ADD_WIDGET, SALogging.Constants.Event.CANCEL_PIN_SHORTCUT, 0L, null, null, 56, null);
                            addItemActivity.finish();
                            return;
                    }
                }
            });
        } else {
            k.Z("binding");
            throw null;
        }
    }

    public final void p(int i6, int i10, String str) {
        h hVar = this.f8109k;
        if (hVar == null) {
            k.Z("binding");
            throw null;
        }
        LinearLayout linearLayout = (LinearLayout) hVar.f24858l;
        TextView textView = new TextView(this);
        TypedArray typedArrayObtainStyledAttributes = textView.getContext().obtainStyledAttributes(new int[]{android.R.attr.textColorPrimary});
        k.l(typedArrayObtainStyledAttributes, "context.obtainStyledAttr…lorPrimary)\n            )");
        textView.setTypeface(Typeface.create(textView.getTypeface(), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false));
        textView.setTextColor(typedArrayObtainStyledAttributes.getColor(0, 0));
        typedArrayObtainStyledAttributes.recycle();
        textView.setText(str + ParserConstants.NEW_LINE + i6 + " x " + i10);
        textView.setTextAlignment(4);
        textView.setPadding(0, textView.getContext().getResources().getDimensionPixelSize(R.dimen.add_item_activity_label_padding), 0, 0);
        textView.setTextSize(0, (float) textView.getResources().getDimensionPixelSize(R.dimen.add_item_activity_label_text_size));
        linearLayout.addView(textView);
    }

    public final void q() {
        String string = getResources().getString(R.string.cannot_add_app_to_homescreen);
        k.l(string, "resources.getString(R.st…ot_add_app_to_homescreen)");
        String str = String.format(string, Arrays.copyOf(new Object[]{this.f8121x}, 1));
        k.l(str, "format(format, *args)");
        Toast.makeText(this, str, 0).show();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0033  */
    public final void r(View view, ClipData clipData, a aVar) {
        boolean z2;
        Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").setPackage(getPackageName()).setFlags(268435456);
        k.l(flags, "Intent(Intent.ACTION_MAI…t.FLAG_ACTIVITY_NEW_TASK)");
        view.startDragAndDrop(clipData, aVar, null, 768);
        LauncherApps.PinItemRequest pinItemRequest = this.f8110l;
        if (pinItemRequest != null) {
            z2 = pinItemRequest.getRequestType() == 1;
        }
        if (z2) {
            i(null);
        }
        startActivity(flags, ActivityOptions.makeCustomAnimation(this, 0, android.R.anim.fade_out).toBundle());
        ((HoneyScreenManager) this.f8116r.getValue()).gotoScreen(HomeScreen.Drag.INSTANCE);
        finish();
    }
}

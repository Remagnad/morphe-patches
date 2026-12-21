package com.android.thememanager.activity;

import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.constraintlayout.utils.widget.ImageFilterButton;
import com.android.thememanager.R;
import com.android.thememanager.basemodule.model.ResourceResolver;
import com.android.thememanager.basemodule.model.v9.TrackInfo;
import com.android.thememanager.basemodule.model.v9.UIUpdateLog;
import com.android.thememanager.basemodule.resource.ResourceHelper;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.resource.model.PathEntry;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.resource.model.ResourceInfo;
import com.android.thememanager.basemodule.ui.view.ResourceScreenView;
import com.android.thememanager.basemodule.utils.d3;
import com.android.thememanager.basemodule.utils.r2;
import com.android.thememanager.basemodule.utils.z1;
import com.android.thememanager.model.PathVideoEntry;
import com.android.thememanager.util.ThemeIntentFlattenUtils;
import com.android.thememanager.util.w0;
import com.android.thememanager.view.ExpandableTextViewWithTitle;
import com.android.thememanager.view.ResourceOperationView;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import com.thememanager.network.NetworkHelper;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class LocalResourceDetailFragment extends ResourceDetailFragment implements ThemeResourceConstants, com.android.thememanager.basemodule.resource.constants.e, com.android.thememanager.util.z.f, ThemeDetailActivity.b {

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    private static final String f35459k1 = "screen_index_tag";
    private boolean E;
    private boolean F;
    protected ResourceScreenView R;
    protected com.android.thememanager.util.z X;
    protected ResourceOperationView Y;
    protected w0 Z;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    protected ScrollView f35460k0;
    protected View D = null;
    private boolean G = false;

    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i10) {
            MethodRecorder.i(15283);
            dialogInterface.dismiss();
            LocalResourceDetailFragment.this.Y.p();
            MethodRecorder.o(15283);
        }
    }

    static /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f35462a;

        static {
            int[] iArr = new int[ResourceDetailFragment.LoadingState.valuesCustom().length];
            f35462a = iArr;
            try {
                iArr[ResourceDetailFragment.LoadingState.NORMAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f35462a[ResourceDetailFragment.LoadingState.LOADING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f35462a[ResourceDetailFragment.LoadingState.FAILED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    protected static class c extends ResourceDetailFragment.b<Resource, Void, Resource> {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f35463d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private com.android.thememanager.basemodule.controller.r f35464e;

        public c(ResourceDetailFragment resourceDetailFragment, int i10, String str) {
            super(resourceDetailFragment, str);
            this.f35463d = i10;
            this.f35464e = resourceDetailFragment.f35477q;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public Resource doInBackground(Resource... resourceArr) {
            MethodRecorder.i(15281);
            Resource resourceJ = resourceArr[0];
            if (resourceJ.getOnlineId() != null) {
                resourceJ = this.f35464e.a().j(resourceJ.getOnlineId());
            }
            MethodRecorder.o(15281);
            return resourceJ;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.android.thememanager.activity.ResourceDetailFragment.b
        /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
        public void e(Resource resource) {
            MethodRecorder.i(15282);
            LocalResourceDetailFragment localResourceDetailFragment = (LocalResourceDetailFragment) this.f35493c.get();
            if (localResourceDetailFragment == null || !r2.Q(localResourceDetailFragment.getActivity())) {
                MethodRecorder.o(15282);
            } else {
                localResourceDetailFragment.C2(this.f35463d, resource);
                MethodRecorder.o(15282);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void A2(View view) {
        EventRecorder.a(view, "lambda$setResourceInfo$2");
        if (!com.android.thememanager.basemodule.privacy.a.d()) {
            this.f35476p.T0(false);
        } else {
            L2();
            this.f35476p.finish();
        }
    }

    private boolean B2() {
        MethodRecorder.i(15250);
        String metaPath = new ResourceResolver(this.f35482v, this.f41172i).getMetaPath();
        boolean z10 = !TextUtils.isEmpty(metaPath) && new File(metaPath).exists();
        MethodRecorder.o(15250);
        return z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C2(int i10, Resource resource) {
        MethodRecorder.i(15257);
        if (i10 != this.f35481u) {
            MethodRecorder.o(15257);
            return;
        }
        if (resource != null) {
            boolean zW2 = w2();
            if (zW2) {
                this.f35482v = resource;
            } else {
                this.f35482v.mergeOnlineProperties(resource);
            }
            e2(zW2);
        } else {
            e2(false);
        }
        if (!x2()) {
            K2(ResourceDetailFragment.LoadingState.FAILED);
        }
        MethodRecorder.o(15257);
    }

    private void I2() {
        MethodRecorder.i(15251);
        if (!"theme".equals(this.f41172i.getResourceCode())) {
            MethodRecorder.o(15251);
            return;
        }
        String[] strArr = new String[1];
        String strN = z1.n(strArr);
        if (strN == null || !strN.equals(this.f35482v.getLocalId()) || TextUtils.equals(strArr[0], this.f35482v.getHash())) {
            MethodRecorder.o(15251);
        } else {
            new miuix.appcompat.app.u.a(this.f35476p).setTitle(R.string.resource_apply).setIconAttribute(android.R.attr.alertDialogIcon).setMessage(R.string.theme_immediately_apply_tip).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).setPositiveButton(android.R.string.ok, new a()).show();
            MethodRecorder.o(15251);
        }
    }

    private void M2() {
        String str;
        MethodRecorder.i(15253);
        if (!this.G) {
            this.G = true;
            String productId = this.f35482v.getProductId();
            if (TextUtils.isEmpty(productId)) {
                productId = this.f35482v.getLocalId();
            }
            TrackInfo trackInfoResourceToTrackInfo = TrackInfo.Companion.create().resourceToTrackInfo(this.f35482v);
            if (NetworkHelper.q()) {
                str = this.f41168e.X0() + com.android.thememanager.basemodule.analysis.f.f40050q6;
            } else {
                str = this.f41168e.X0() + com.android.thememanager.basemodule.analysis.f.f40059r6;
            }
            j4.b.q(F1(), this.f41172i.getResourceCode(), productId, str, trackInfoResourceToTrackInfo);
        }
        MethodRecorder.o(15253);
    }

    private void m2() {
        MethodRecorder.i(15225);
        this.X.j(s2(), t2());
        MethodRecorder.o(15225);
    }

    private View o2(List<UIUpdateLog> list) {
        MethodRecorder.i(15237);
        if (list == null || list.isEmpty()) {
            MethodRecorder.o(15237);
            return null;
        }
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.detail_local_update_log_horizontal_padding);
        int i10 = (int) (((double) dimensionPixelSize) * 1.5d);
        LinearLayout linearLayout = new LinearLayout(this.f35476p);
        linearLayout.setBackgroundResource(R.drawable.resource_info_bg);
        int i11 = 1;
        linearLayout.setOrientation(1);
        linearLayout.setPaddingRelative(dimensionPixelSize, i10, dimensionPixelSize, i10);
        TextView textView = new TextView(this.f35476p);
        textView.setGravity(17);
        textView.setTextColor(getResources().getColor(R.color.resource_section_title_color));
        textView.setPaddingRelative(0, 0, 0, dimensionPixelSize);
        textView.setText(R.string.resource_detail_update_log_title);
        linearLayout.addView(textView);
        ScrollView scrollView = new ScrollView(this.f35476p);
        scrollView.setVerticalScrollBarEnabled(false);
        linearLayout.addView(scrollView);
        LinearLayout linearLayout2 = new LinearLayout(this.f35476p);
        linearLayout2.setOrientation(1);
        scrollView.addView(linearLayout2);
        int color = getResources().getColor(R.color.resource_detail_category_content_color);
        int dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.detail_local_update_log_indicator_top_padding);
        int i12 = 0;
        while (i12 < list.size()) {
            UIUpdateLog uIUpdateLog = list.get(i12);
            TextView textView2 = new TextView(this.f35476p);
            textView2.setTextColor(color);
            textView2.setPaddingRelative(0, (i12 == 0 ? 0 : i11) * dimensionPixelSize, 0, dimensionPixelSize);
            textView2.setText(uIUpdateLog.getTitle());
            linearLayout2.addView(textView2);
            List<String> items = uIUpdateLog.getItems();
            int i13 = 0;
            while (i13 < items.size()) {
                String str = items.get(i13);
                LinearLayout linearLayout3 = new LinearLayout(this.f35476p);
                linearLayout3.setOrientation(0);
                if (list.size() > i11 || items.size() > i11) {
                    ImageView imageView = new ImageView(this.f35476p);
                    imageView.setImageResource(R.drawable.resource_text_item_indicator);
                    imageView.setPaddingRelative(0, dimensionPixelSize2, 0, 0);
                    linearLayout3.addView(imageView);
                }
                TextView textView3 = new TextView(this.f35476p);
                textView3.setTextColor(color);
                d3.U(textView3, str);
                linearLayout3.addView(textView3);
                linearLayout2.addView(linearLayout3);
                i13++;
                i11 = 1;
            }
            i12++;
            i11 = 1;
        }
        MethodRecorder.o(15237);
        return linearLayout;
    }

    private List<PathEntry> s2() {
        List<PathEntry> previews;
        MethodRecorder.i(15226);
        ArrayList arrayList = new ArrayList();
        ResourceResolver resourceResolver = new ResourceResolver(this.f35482v, this.f41172i);
        if (!w2()) {
            List<String> buildInPreviews = resourceResolver.getBuildInPreviews();
            z1.h(buildInPreviews, this.f41172i, this.f35482v);
            if (!com.android.thememanager.basemodule.utils.z.o(buildInPreviews)) {
                Iterator<String> it = buildInPreviews.iterator();
                while (it.hasNext()) {
                    arrayList.add(new PathEntry(it.next(), null));
                }
            }
        }
        if (arrayList.isEmpty() && (previews = resourceResolver.getPreviews()) != null) {
            if (this.f35482v.hasVideo()) {
                PathVideoEntry pathVideoEntry = new PathVideoEntry();
                ResourceInfo onlineInfo = this.f35482v.getOnlineInfo();
                pathVideoEntry.setOnlinePath(onlineInfo.getExtraMeta(a3.e.Za));
                pathVideoEntry.setOnlineSecondPath(onlineInfo.getExtraMeta(a3.e.f241ab));
                arrayList.add(pathVideoEntry);
                this.X.J(false);
            }
            arrayList.addAll(previews);
        }
        while (arrayList.size() > 15) {
            arrayList.remove(arrayList.size() - 1);
        }
        MethodRecorder.o(15226);
        return arrayList;
    }

    private int t2() {
        MethodRecorder.i(15227);
        int i10 = this.f35481u;
        int i11 = (i10 <= 0 || !ThemeResourceConstants.cs.equals(this.f35479s.get(i10).getLocalInfo().getScreenRatio())) ? R.fraction.resource_preview_ratio : R.fraction.resource_preview_ratio_18_9;
        MethodRecorder.o(15227);
        return i11;
    }

    private ThemeDetailActivity v2() {
        MethodRecorder.i(15244);
        ThemeDetailActivity themeDetailActivity = (ThemeDetailActivity) this.f35476p;
        MethodRecorder.o(15244);
        return themeDetailActivity;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void y2(View view) {
        EventRecorder.a(view, "lambda$setResourceInfo$0");
        if (com.android.thememanager.basemodule.utils.device.a.f0() || com.android.thememanager.basemodule.privacy.a.d()) {
            L2();
        } else {
            this.f35476p.T0(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void z2(View view) {
        EventRecorder.a(view, "lambda$setResourceInfo$1");
        if (com.android.thememanager.basemodule.privacy.a.d()) {
            D2();
        } else {
            this.f35476p.T0(false);
        }
    }

    @Override // com.android.thememanager.util.z.f
    public boolean D() {
        MethodRecorder.i(15254);
        if (!"miwallpaper".equals(this.f41172i.getResourceCode())) {
            MethodRecorder.o(15254);
            return false;
        }
        String contentPath = new ResourceResolver(this.f35482v, this.f41172i).getContentPath();
        Intent intent = new Intent();
        intent.setClassName("com.miui.miwallpaper", com.android.thememanager.basemodule.resource.constants.e.em);
        intent.putExtra(com.android.thememanager.basemodule.resource.constants.e.om, contentPath);
        startActivity(intent);
        MethodRecorder.o(15254);
        return true;
    }

    protected void D2() {
        MethodRecorder.i(15239);
        Intent intentR2 = r2();
        if (intentR2 != null) {
            startActivityForResult(intentR2, 0);
        }
        MethodRecorder.o(15239);
    }

    protected void E2(int i10) {
        MethodRecorder.i(15247);
        q2(i10).executeOnExecutor(com.android.thememanager.basemodule.utils.m.f(), this.f35479s.get(i10));
        MethodRecorder.o(15247);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseFragment
    public String F1() {
        MethodRecorder.i(15242);
        Resource resource = this.f35482v;
        if (resource != null) {
            String str = String.format(com.android.thememanager.basemodule.analysis.a.oh, z1.u(this.f41172i, resource));
            MethodRecorder.o(15242);
            return str;
        }
        String strF1 = super.F1();
        MethodRecorder.o(15242);
        return strF1;
    }

    protected void F2(boolean z10) {
        MethodRecorder.i(15229);
        if (z10) {
            miuix.appcompat.app.b bVarD1 = D1();
            if (bVarD1 != null) {
                this.f35460k0.setPaddingRelative(0, bVarD1.q(), 0, 0);
            }
        } else {
            this.f35460k0.setPaddingRelative(0, 0, 0, 0);
        }
        MethodRecorder.o(15229);
    }

    @Override // com.android.thememanager.activity.ThemeDetailActivity.b
    public void G0(boolean z10) {
        com.android.thememanager.util.z zVar;
        MethodRecorder.i(15228);
        if (z10 && (zVar = this.X) != null && !zVar.z() && D1() != null) {
            F2(true);
        }
        MethodRecorder.o(15228);
    }

    protected void G2() {
        ImageFilterButton imageFilterButton;
        MethodRecorder.i(15234);
        if (!isAdded() || isDetached() || K1()) {
            MethodRecorder.o(15234);
            return;
        }
        ResourceInfo resourceInfoU2 = u2();
        TextView textView = this.f35483w;
        if (textView != null) {
            textView.setText(this.f35482v.getTitle());
        }
        TextView textView2 = (TextView) U1(R.id.resource_detail_header_price);
        if (this.f35482v.getProductPrice() <= 0) {
            textView2.setText(getResources().getString(R.string.resource_price_free));
        } else {
            textView2.setText(ResourceHelper.m(this.f35482v));
        }
        ((TextView) U1(R.id.resource_detail_header_title)).setText(this.f35482v.getTitle());
        TextView textView3 = (TextView) U1(R.id.resource_detail_header_size);
        if (this.f35482v.isSystemOrPreCutsRes()) {
            textView3.setVisibility(8);
            U1(R.id.resource_detail_header_size_divider).setVisibility(8);
        } else {
            textView3.setText(ResourceHelper.k(resourceInfoU2.getSize()));
        }
        if (TextUtils.isEmpty(resourceInfoU2.getDesigner())) {
            U1(R.id.resource_detail_header_size_divider).setVisibility(8);
            U1(R.id.resource_detail_header_designer).setVisibility(8);
        } else {
            TextView textView4 = (TextView) U1(R.id.resource_detail_header_designer);
            textView4.setText(getResources().getString(R.string.resource_detail_header_theme_designer_title, resourceInfoU2.getDesigner()));
            if (com.android.thememanager.basemodule.utils.device.a.f0()) {
                textView4.setCompoundDrawablesRelativeWithIntrinsicBounds(0, 0, R.drawable.arrow_right, 0);
                textView4.setOnClickListener(new View.OnClickListener() { // from class: com.android.thememanager.activity.p
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f35658a.y2(view);
                    }
                });
            }
        }
        if (J2() && this.D == null) {
            View viewO2 = o2(UIUpdateLog.createFromResource(this.f35482v));
            this.D = viewO2;
            this.X.G(viewO2);
        }
        ExpandableTextViewWithTitle expandableTextViewWithTitle = (ExpandableTextViewWithTitle) U1(R.id.resource_description);
        expandableTextViewWithTitle.setTitle(R.string.description_summary);
        expandableTextViewWithTitle.setContent(resourceInfoU2.getDescription());
        expandableTextViewWithTitle.setVisibility(TextUtils.isEmpty(resourceInfoU2.getDescription()) ? 8 : 0);
        if (n2()) {
            U1(R.id.jumpBtnCard).setVisibility(0);
            U1(R.id.jumpToOnlineBtn).setOnClickListener(new View.OnClickListener() { // from class: com.android.thememanager.activity.q
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f35659a.z2(view);
                }
            });
            if (resourceInfoU2.getDesigner() != null) {
                U1(R.id.jumpToSameAuthorBtn).setOnClickListener(new View.OnClickListener() { // from class: com.android.thememanager.activity.r
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f35660a.A2(view);
                    }
                });
            } else {
                U1(R.id.jumpToSameAuthorBtn).setVisibility(8);
            }
        }
        if (this.Z.a0() && (imageFilterButton = this.f35484x) != null) {
            imageFilterButton.setVisibility(0);
        }
        TextView textView5 = (TextView) U1(R.id.author);
        String strTrim = resourceInfoU2.getAuthor() != null ? resourceInfoU2.getAuthor().trim() : null;
        if (TextUtils.isEmpty(strTrim)) {
            textView5.setVisibility(8);
        } else {
            textView5.setText(getString(R.string.local_resouce_creator_name, strTrim));
        }
        F2(true);
        v2().M1(this.Y, this.f35482v);
        View viewU1 = U1(R.id.contentArea);
        viewU1.setPadding(viewU1.getPaddingStart(), viewU1.getPaddingTop(), viewU1.getPaddingEnd(), this.Y.getMeasuredHeight() + getResources().getDimensionPixelSize(R.dimen.theme_detail_horizontal_offset));
        MethodRecorder.o(15234);
    }

    protected void H2() {
        MethodRecorder.i(15230);
        this.Z.X0(this.f35482v);
        MethodRecorder.o(15230);
    }

    protected boolean J2() {
        MethodRecorder.i(15221);
        boolean z10 = false;
        boolean z11 = this.f41172i.getResourceFormat() == 1 || this.f41172i.getResourceFormat() == 4;
        w0 w0Var = this.Z;
        boolean z12 = w0Var != null && w0Var.m0();
        if (z11 && z12) {
            z10 = true;
        }
        MethodRecorder.o(15221);
        return z10;
    }

    protected void K2(ResourceDetailFragment.LoadingState loadingState) {
        MethodRecorder.i(15231);
        View viewU1 = U1(R.id.loading_detail);
        if (viewU1 == null || this.f35460k0 == null || this.Y == null) {
            MethodRecorder.o(15231);
            return;
        }
        int i10 = b.f35462a[loadingState.ordinal()];
        if (i10 == 1) {
            this.f35460k0.setVisibility(0);
            this.Y.setVisibility(0);
            viewU1.setVisibility(8);
        } else if (i10 == 2) {
            this.f35460k0.setVisibility(8);
            this.Y.setVisibility(4);
            viewU1.setVisibility(0);
        } else if (i10 == 3) {
            this.f35460k0.setVisibility(8);
            this.Y.setVisibility(4);
            viewU1.setVisibility(0);
            U1(R.id.loading_progress).setVisibility(4);
            ((TextView) U1(R.id.loading_text)).setText(R.string.loading_resource_detail_fail);
        }
        MethodRecorder.o(15231);
    }

    protected void L2() {
        MethodRecorder.i(15236);
        String strP2 = p2();
        g2(strP2, String.format(a3.e.X6, strP2), com.android.thememanager.basemodule.controller.online.f.C(strP2, -1, this.f41172i.getResourceStamp()));
        MethodRecorder.o(15236);
    }

    @Override // com.android.thememanager.activity.ResourceDetailFragment
    protected void T1() throws Exception {
        MethodRecorder.i(15246);
        E2(this.f35481u);
        super.T1();
        w0 w0Var = this.Z;
        if (w0Var != null) {
            w0Var.X0(this.f35482v);
        }
        if (this.E) {
            this.E = false;
            this.Y.q();
        } else if (this.F) {
            this.Z.V0(true);
            this.F = false;
            this.Y.p();
        } else {
            I2();
        }
        MethodRecorder.o(15246);
    }

    @Override // com.android.thememanager.activity.ResourceDetailFragment
    protected Resource V1(Intent intent) {
        MethodRecorder.i(15243);
        this.E = intent.getBooleanExtra(a3.c.f197r0, false);
        this.F = intent.getBooleanExtra(a3.c.f201s0, false);
        intent.removeExtra(a3.c.f197r0);
        intent.removeExtra(a3.c.f201s0);
        Uri data = intent.getData();
        if (data == null || !a3.c.f208u1.equals(intent.getScheme())) {
            Resource resourceV1 = super.V1(intent);
            MethodRecorder.o(15243);
            return resourceV1;
        }
        Resource resourceF = this.f35477q.a().f(data.getFragment());
        if (resourceF == null) {
            resourceF = new Resource();
        }
        MethodRecorder.o(15243);
        return resourceF;
    }

    @Override // com.android.thememanager.activity.ThemeDetailActivity.b
    public void a0() {
        MethodRecorder.i(15256);
        h2();
        w0 w0Var = this.Z;
        if (w0Var != null) {
            w0Var.O0(this.f41172i, this.f35477q);
        }
        MethodRecorder.o(15256);
    }

    @Override // com.android.thememanager.activity.ResourceDetailFragment
    protected void e2(boolean z10) {
        MethodRecorder.i(15249);
        if (x2()) {
            K2(ResourceDetailFragment.LoadingState.NORMAL);
            H2();
            G2();
            if (z10) {
                m2();
            }
        } else {
            K2(ResourceDetailFragment.LoadingState.LOADING);
        }
        MethodRecorder.o(15249);
    }

    @Override // com.android.thememanager.activity.ResourceDetailFragment
    protected void f2(Bundle bundle) {
        MethodRecorder.i(15224);
        super.f2(bundle);
        this.f35460k0 = (ScrollView) U1(R.id.childroot);
        this.R = (ResourceScreenView) U1(R.id.screenview);
        com.android.thememanager.util.z zVar = new com.android.thememanager.util.z((ThemeDetailActivity) this.f35476p, w2(), (ViewGroup) U1(R.id.root), this.R, (ImageView) U1(R.id.coverview), this.f41172i, t2());
        this.X = zVar;
        zVar.I(this);
        this.Y = (ResourceOperationView) U1(R.id.operationBar);
        r2.A0(U1(R.id.root));
        this.Y.setResourceOperationListener(this);
        w0 w0VarG1 = ((ThemeDetailActivity) this.f35476p).G1(this.f41172i, this.Y);
        this.Z = w0VarG1;
        w0VarG1.V(this.f35477q, w2());
        getLifecycle().c(this.Z);
        if (bundle != null && this.X != null && bundle.containsKey(f35459k1)) {
            this.X.K(bundle.getInt(f35459k1));
        }
        MethodRecorder.o(15224);
    }

    protected boolean n2() {
        MethodRecorder.i(15238);
        boolean z10 = !TextUtils.isEmpty(this.f35482v.getOnlineId()) && (com.android.thememanager.basemodule.resource.a.g(this.f41172i.getResourceCode()) || (com.android.thememanager.basemodule.resource.a.e(this.f41172i.getResourceCode()) && com.android.thememanager.basemodule.utils.r.g()));
        MethodRecorder.o(15238);
        return z10;
    }

    @Override // com.android.thememanager.activity.ResourceDetailFragment, androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        MethodRecorder.i(15223);
        super.onActivityCreated(bundle);
        if (ThemeResourceConstants.Aq.equals(this.f41172i.getResourceCode())) {
            com.android.thememanager.basemodule.analysis.b.t(com.android.thememanager.basemodule.analysis.a.oj, true);
        }
        MethodRecorder.o(15223);
    }

    @Override // miuix.appcompat.app.Fragment, miuix.appcompat.app.p0
    public View onInflateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        MethodRecorder.i(15222);
        View viewInflate = layoutInflater.inflate(R.layout.resource_detail, (ViewGroup) null);
        MethodRecorder.o(15222);
        return viewInflate;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseFragment, androidx.fragment.app.Fragment
    public void onPause() {
        EventRecorder.a(5, "com/android/thememanager/activity/LocalResourceDetailFragment", "onPause");
        MethodRecorder.i(15233);
        LifeCycleRecorder.onTraceBegin(5, "com/android/thememanager/activity/LocalResourceDetailFragment", "onPause");
        ResourceScreenView resourceScreenView = this.R;
        if (resourceScreenView != null) {
            resourceScreenView.q();
        }
        super.onPause();
        LifeCycleRecorder.onTraceEnd(5, "com/android/thememanager/activity/LocalResourceDetailFragment", "onPause");
        MethodRecorder.o(15233);
    }

    @Override // miuix.appcompat.app.Fragment, androidx.fragment.app.Fragment
    public void onResume() {
        EventRecorder.a(5, "com/android/thememanager/activity/LocalResourceDetailFragment", "onResume");
        MethodRecorder.i(15252);
        LifeCycleRecorder.onTraceBegin(5, "com/android/thememanager/activity/LocalResourceDetailFragment", "onResume");
        super.onResume();
        M2();
        if (!w2() && v2().E1() == ThemeIntentFlattenUtils.LaunchSource.FROM_INTERNAL_LOCAL_LIST && !B2()) {
            this.f35476p.finish();
        }
        LifeCycleRecorder.onTraceEnd(5, "com/android/thememanager/activity/LocalResourceDetailFragment", "onResume");
        MethodRecorder.o(15252);
    }

    @Override // com.android.thememanager.activity.ResourceDetailFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        MethodRecorder.i(15232);
        super.onSaveInstanceState(bundle);
        com.android.thememanager.util.z zVar = this.X;
        if (zVar != null) {
            bundle.putInt(f35459k1, zVar.r());
        }
        MethodRecorder.o(15232);
    }

    protected String p2() {
        MethodRecorder.i(15235);
        String designer = u2().getDesigner();
        MethodRecorder.o(15235);
        return designer;
    }

    protected c q2(int i10) {
        MethodRecorder.i(15248);
        c cVar = new c(this, i10, "downloadDetail-" + i10);
        MethodRecorder.o(15248);
        return cVar;
    }

    protected Intent r2() {
        MethodRecorder.i(15240);
        String onlineId = this.f35482v.getOnlineId();
        if (TextUtils.isEmpty(onlineId)) {
            MethodRecorder.o(15240);
            return null;
        }
        Intent intent = new Intent(com.android.thememanager.basemodule.resource.e.f40967m);
        com.android.thememanager.basemodule.controller.p.m(intent, this.f41172i);
        intent.setData(Uri.parse(a3.c.f205t1 + onlineId));
        MethodRecorder.o(15240);
        return intent;
    }

    @Override // com.android.thememanager.activity.ThemeDetailActivity.b
    public boolean s0() {
        MethodRecorder.i(15255);
        com.android.thememanager.util.z zVar = this.X;
        if (zVar == null || !zVar.z()) {
            MethodRecorder.o(15255);
            return false;
        }
        this.X.p();
        MethodRecorder.o(15255);
        return true;
    }

    @Override // com.android.thememanager.detail.ResourceOperationListener
    public void t0() {
        MethodRecorder.i(15241);
        ImageFilterButton imageFilterButton = this.f35484x;
        if (imageFilterButton != null && imageFilterButton.getVisibility() == 0) {
            this.f35484x.setEnabled((this.Z.e0() || this.Z.i0()) ? false : true);
        }
        MethodRecorder.o(15241);
    }

    protected ResourceInfo u2() {
        MethodRecorder.i(15259);
        ResourceInfo onlineInfo = ((ThemeDetailActivity) this.f35476p).K1() ? this.f35482v.getOnlineInfo() : this.f35482v.getLocalInfo();
        MethodRecorder.o(15259);
        return onlineInfo;
    }

    public boolean w2() {
        MethodRecorder.i(15258);
        boolean zK1 = ((ThemeDetailActivity) this.f35476p).K1();
        MethodRecorder.o(15258);
        return zK1;
    }

    protected boolean x2() {
        MethodRecorder.i(15245);
        if (v2().E1() == ThemeIntentFlattenUtils.LaunchSource.FROM_EXTERNAL_LOCAL_URI) {
            boolean zB2 = B2();
            MethodRecorder.o(15245);
            return zB2;
        }
        boolean z10 = u2() != null;
        MethodRecorder.o(15245);
        return z10;
    }
}

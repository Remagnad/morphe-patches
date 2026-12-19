package com.samsung.app.honeyspace.edge;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import ba.k;
import com.honeyspace.ui.common.widget.a;
import com.samsung.app.honeyspace.edge.CocktailBarPermissionActivity;
import com.sec.android.app.launcher.R;
import n0.g;
import w6.f;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBarPermissionActivity extends Activity {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f7670j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Handler f7671e = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f7672h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String[] f7673i = {"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};

    public final void a() {
        this.f7671e.postDelayed(new a(20, this), 330L);
    }

    @Override // android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        hi.a.d1(this);
        String[] strArr = this.f7673i;
        boolean z2 = false;
        if (g.a(this, strArr[1]) + g.a(this, strArr[0]) == 0) {
            a();
            return;
        }
        requestPermissions(strArr, 0);
        if (!shouldShowRequestPermissionRationale(strArr[0]) && !shouldShowRequestPermissionRationale(strArr[1])) {
            z2 = true;
        }
        this.f7672h = z2;
    }

    @Override // android.app.Activity
    public final void onRequestPermissionsResult(int i6, String[] strArr, int[] iArr) {
        boolean z2;
        Drawable drawableLoadIcon;
        String string;
        if (i6 != 0) {
            super.onRequestPermissionsResult(i6, strArr, iArr);
            return;
        }
        if (strArr.length == 0) {
            a();
            return;
        }
        final String str = strArr[0];
        String[] strArr2 = this.f7673i;
        if (!strArr2[0].equals(str) || (strArr.length > 1 && !strArr2[1].equals(strArr[1]))) {
            super.onRequestPermissionsResult(i6, strArr, iArr);
            return;
        }
        int length = iArr.length;
        int i10 = 0;
        while (true) {
            if (i10 >= length) {
                z2 = true;
                break;
            } else {
                if (iArr[i10] != 0) {
                    z2 = false;
                    break;
                }
                i10++;
            }
        }
        if (z2 || !this.f7672h || shouldShowRequestPermissionRationale(strArr2[0]) || shouldShowRequestPermissionRationale(strArr2[1])) {
            a();
        } else {
            final f fVar = new f(8, this);
            LinearLayout linearLayout = (LinearLayout) View.inflate(this, R.layout.permission_popup, null);
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setView(R.layout.permission_popup);
            ((TextView) linearLayout.findViewById(R.id.title)).setText(R.string.permission_popup_title);
            ((TextView) linearLayout.findViewById(R.id.description)).setText(R.string.permission_popup_body);
            if (str.contains("android.permission.READ_MEDIA_IMAGES")) {
                View viewInflate = ((LayoutInflater) getSystemService("layout_inflater")).inflate(R.layout.permission_list_item, (ViewGroup) null);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                ImageView imageView = (ImageView) viewInflate.findViewById(R.id.icon);
                TextView textView = (TextView) viewInflate.findViewById(R.id.name);
                try {
                    PackageManager packageManager = getPackageManager();
                    drawableLoadIcon = packageManager != null ? packageManager.getPermissionGroupInfo("android.permission-group.READ_MEDIA_VISUAL", 128).loadIcon(packageManager) : null;
                } catch (PackageManager.NameNotFoundException e3) {
                    Log.e("Edge.PackageUtils", e3.getMessage(), e3);
                }
                imageView.setImageDrawable(drawableLoadIcon);
                try {
                    PackageManager packageManager2 = getPackageManager();
                    string = packageManager2 != null ? packageManager2.getPermissionGroupInfo("android.permission-group.READ_MEDIA_VISUAL", 128).loadLabel(packageManager2).toString() : null;
                } catch (PackageManager.NameNotFoundException | Resources.NotFoundException e10) {
                    Log.e("Edge.PackageUtils", e10.getMessage(), e10);
                }
                textView.setText(string);
                linearLayout.addView(viewInflate, layoutParams);
            }
            builder.setView(linearLayout);
            final int i11 = 0;
            builder.setNegativeButton(android.R.string.cancel, new DialogInterface.OnClickListener(fVar, str, i11) { // from class: ai.a

                /* JADX INFO: renamed from: e, reason: collision with root package name */
                public final /* synthetic */ int f441e;

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ w6.f f442h;

                {
                    this.f441e = i11;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i12) {
                    int i13 = this.f441e;
                    w6.f fVar2 = this.f442h;
                    switch (i13) {
                        case 0:
                            int i14 = CocktailBarPermissionActivity.f7670j;
                            if (fVar2 != null) {
                                ((CocktailBarPermissionActivity) fVar2.f24683h).a();
                            }
                            break;
                        default:
                            int i15 = CocktailBarPermissionActivity.f7670j;
                            if (fVar2 != null) {
                                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
                                intent.addCategory("android.intent.category.DEFAULT");
                                intent.setData(Uri.parse("package:com.sec.android.app.launcher"));
                                intent.setFlags(276824064);
                                CocktailBarPermissionActivity cocktailBarPermissionActivity = (CocktailBarPermissionActivity) fVar2.f24683h;
                                cocktailBarPermissionActivity.startActivity(intent);
                                cocktailBarPermissionActivity.finish();
                            }
                            break;
                    }
                }
            });
            final int i12 = 1;
            builder.setOnCancelListener(new k(i12, fVar, str));
            builder.setPositiveButton(R.string.settings_caps, new DialogInterface.OnClickListener(fVar, str, i12) { // from class: ai.a

                /* JADX INFO: renamed from: e, reason: collision with root package name */
                public final /* synthetic */ int f441e;

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ w6.f f442h;

                {
                    this.f441e = i12;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i13) {
                    int i14 = this.f441e;
                    w6.f fVar2 = this.f442h;
                    switch (i14) {
                        case 0:
                            int i15 = CocktailBarPermissionActivity.f7670j;
                            if (fVar2 != null) {
                                ((CocktailBarPermissionActivity) fVar2.f24683h).a();
                            }
                            break;
                        default:
                            int i16 = CocktailBarPermissionActivity.f7670j;
                            if (fVar2 != null) {
                                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
                                intent.addCategory("android.intent.category.DEFAULT");
                                intent.setData(Uri.parse("package:com.sec.android.app.launcher"));
                                intent.setFlags(276824064);
                                CocktailBarPermissionActivity cocktailBarPermissionActivity = (CocktailBarPermissionActivity) fVar2.f24683h;
                                cocktailBarPermissionActivity.startActivity(intent);
                                cocktailBarPermissionActivity.finish();
                            }
                            break;
                    }
                }
            });
            builder.create().show();
        }
        super.onRequestPermissionsResult(i6, strArr, iArr);
    }
}

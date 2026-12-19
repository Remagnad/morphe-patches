package androidx.preference;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.ComponentCallbacks2;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import s2.m;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class PreferenceDialogFragment extends DialogFragment implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public DialogPreference f2991e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CharSequence f2992h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f2993i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f2994j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f2995k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2996l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public BitmapDrawable f2997m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2998n;

    @Deprecated
    public PreferenceDialogFragment() {
    }

    public final DialogPreference a() {
        if (this.f2991e == null) {
            this.f2991e = (DialogPreference) ((s2.b) getTargetFragment()).b(getArguments().getString("key"));
        }
        return this.f2991e;
    }

    public void b(View view) {
        int i6;
        View viewFindViewById = view.findViewById(R.id.message);
        if (viewFindViewById != null) {
            CharSequence charSequence = this.f2995k;
            if (TextUtils.isEmpty(charSequence)) {
                i6 = 8;
            } else {
                if (viewFindViewById instanceof TextView) {
                    ((TextView) viewFindViewById).setText(charSequence);
                }
                i6 = 0;
            }
            if (viewFindViewById.getVisibility() != i6) {
                viewFindViewById.setVisibility(i6);
            }
        }
    }

    public abstract void c(boolean z2);

    public void d(AlertDialog.Builder builder) {
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        this.f2998n = i6;
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        ComponentCallbacks2 targetFragment = getTargetFragment();
        if (!(targetFragment instanceof s2.b)) {
            throw new IllegalStateException("Target fragment must implement TargetFragment interface");
        }
        s2.b bVar = (s2.b) targetFragment;
        String string = getArguments().getString("key");
        if (bundle != null) {
            this.f2992h = bundle.getCharSequence("PreferenceDialogFragment.title");
            this.f2993i = bundle.getCharSequence("PreferenceDialogFragment.positiveText");
            this.f2994j = bundle.getCharSequence("PreferenceDialogFragment.negativeText");
            this.f2995k = bundle.getCharSequence("PreferenceDialogFragment.message");
            this.f2996l = bundle.getInt("PreferenceDialogFragment.layout", 0);
            Bitmap bitmap = (Bitmap) bundle.getParcelable("PreferenceDialogFragment.icon");
            if (bitmap != null) {
                this.f2997m = new BitmapDrawable(getResources(), bitmap);
                return;
            }
            return;
        }
        DialogPreference dialogPreference = (DialogPreference) bVar.b(string);
        this.f2991e = dialogPreference;
        this.f2992h = dialogPreference.f2932d0;
        this.f2993i = dialogPreference.f2934g0;
        this.f2994j = dialogPreference.f2935h0;
        this.f2995k = dialogPreference.f2933e0;
        this.f2996l = dialogPreference.f2936i0;
        Drawable drawable = dialogPreference.f0;
        if (drawable == null || (drawable instanceof BitmapDrawable)) {
            this.f2997m = (BitmapDrawable) drawable;
            return;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        this.f2997m = new BitmapDrawable(getResources(), bitmapCreateBitmap);
    }

    @Override // android.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        Activity activity = getActivity();
        this.f2998n = -2;
        AlertDialog.Builder negativeButton = new AlertDialog.Builder(activity).setTitle(this.f2992h).setIcon(this.f2997m).setPositiveButton(this.f2993i, this).setNegativeButton(this.f2994j, this);
        int i6 = this.f2996l;
        View viewInflate = i6 != 0 ? LayoutInflater.from(activity).inflate(i6, (ViewGroup) null) : null;
        if (viewInflate != null) {
            b(viewInflate);
            negativeButton.setView(viewInflate);
        } else {
            negativeButton.setMessage(this.f2995k);
        }
        d(negativeButton);
        AlertDialog alertDialogCreate = negativeButton.create();
        if (this instanceof EditTextPreferenceDialogFragment) {
            m.a(alertDialogCreate.getWindow());
        }
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
        c(this.f2998n == -1);
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putCharSequence("PreferenceDialogFragment.title", this.f2992h);
        bundle.putCharSequence("PreferenceDialogFragment.positiveText", this.f2993i);
        bundle.putCharSequence("PreferenceDialogFragment.negativeText", this.f2994j);
        bundle.putCharSequence("PreferenceDialogFragment.message", this.f2995k);
        bundle.putInt("PreferenceDialogFragment.layout", this.f2996l);
        BitmapDrawable bitmapDrawable = this.f2997m;
        if (bitmapDrawable != null) {
            bundle.putParcelable("PreferenceDialogFragment.icon", bitmapDrawable.getBitmap());
        }
    }
}

package androidx.preference;

import android.R;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import f.k;
import f.o;
import f.p;
import h3.f;
import s2.n;

/* JADX INFO: loaded from: classes.dex */
public abstract class PreferenceDialogFragmentCompat extends DialogFragment implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public DialogPreference f2999e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CharSequence f3000h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f3001i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f3002j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f3003k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f3004l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public BitmapDrawable f3005m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3006n;

    public final DialogPreference l() {
        if (this.f2999e == null) {
            this.f2999e = (DialogPreference) ((s2.b) getTargetFragment()).b(requireArguments().getString("key"));
        }
        return this.f2999e;
    }

    public void m(View view) {
        int i6;
        View viewFindViewById = view.findViewById(R.id.message);
        if (viewFindViewById != null) {
            CharSequence charSequence = this.f3003k;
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

    public abstract void n(boolean z2);

    public void o(o oVar) {
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        this.f3006n = i6;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        f targetFragment = getTargetFragment();
        if (!(targetFragment instanceof s2.b)) {
            throw new IllegalStateException("Target fragment must implement TargetFragment interface");
        }
        s2.b bVar = (s2.b) targetFragment;
        String string = requireArguments().getString("key");
        if (bundle != null) {
            this.f3000h = bundle.getCharSequence("PreferenceDialogFragment.title");
            this.f3001i = bundle.getCharSequence("PreferenceDialogFragment.positiveText");
            this.f3002j = bundle.getCharSequence("PreferenceDialogFragment.negativeText");
            this.f3003k = bundle.getCharSequence("PreferenceDialogFragment.message");
            this.f3004l = bundle.getInt("PreferenceDialogFragment.layout", 0);
            Bitmap bitmap = (Bitmap) bundle.getParcelable("PreferenceDialogFragment.icon");
            if (bitmap != null) {
                this.f3005m = new BitmapDrawable(getResources(), bitmap);
                return;
            }
            return;
        }
        DialogPreference dialogPreference = (DialogPreference) bVar.b(string);
        this.f2999e = dialogPreference;
        this.f3000h = dialogPreference.f2932d0;
        this.f3001i = dialogPreference.f2934g0;
        this.f3002j = dialogPreference.f2935h0;
        this.f3003k = dialogPreference.f2933e0;
        this.f3004l = dialogPreference.f2936i0;
        Drawable drawable = dialogPreference.f0;
        if (drawable == null || (drawable instanceof BitmapDrawable)) {
            this.f3005m = (BitmapDrawable) drawable;
            return;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        this.f3005m = new BitmapDrawable(getResources(), bitmapCreateBitmap);
    }

    @Override // androidx.fragment.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        this.f3006n = -2;
        o oVar = new o(requireContext());
        CharSequence charSequence = this.f3000h;
        Object obj = oVar.f10082h;
        ((k) obj).f9991d = charSequence;
        ((k) obj).f9990c = this.f3005m;
        k kVar = (k) obj;
        kVar.f9994g = this.f3001i;
        kVar.f9995h = this;
        k kVar2 = (k) obj;
        kVar2.f9996i = this.f3002j;
        kVar2.f9997j = this;
        requireContext();
        int i6 = this.f3004l;
        View viewInflate = i6 != 0 ? getLayoutInflater().inflate(i6, (ViewGroup) null) : null;
        if (viewInflate != null) {
            m(viewInflate);
            ((k) oVar.f10082h).f10002o = viewInflate;
        } else {
            ((k) oVar.f10082h).f9993f = this.f3003k;
        }
        o(oVar);
        p pVarB = oVar.b();
        if (this instanceof EditTextPreferenceDialogFragmentCompat) {
            n.a(pVarB.getWindow());
        }
        return pVarB;
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
        n(this.f3006n == -1);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putCharSequence("PreferenceDialogFragment.title", this.f3000h);
        bundle.putCharSequence("PreferenceDialogFragment.positiveText", this.f3001i);
        bundle.putCharSequence("PreferenceDialogFragment.negativeText", this.f3002j);
        bundle.putCharSequence("PreferenceDialogFragment.message", this.f3003k);
        bundle.putInt("PreferenceDialogFragment.layout", this.f3004l);
        BitmapDrawable bitmapDrawable = this.f3005m;
        if (bitmapDrawable != null) {
            bundle.putParcelable("PreferenceDialogFragment.icon", bitmapDrawable.getBitmap());
        }
    }
}

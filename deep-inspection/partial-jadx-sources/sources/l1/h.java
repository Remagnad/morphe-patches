package l1;

import android.text.InputFilter;
import android.text.method.PasswordTransformationMethod;
import android.text.method.TransformationMethod;
import android.util.SparseArray;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class h extends w6.e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f16658i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final f f16659j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f16660k;

    public h(TextView textView) {
        super(26);
        this.f16658i = textView;
        this.f16660k = true;
        this.f16659j = new f(textView);
    }

    @Override // w6.e
    public final InputFilter[] c(InputFilter[] inputFilterArr) {
        if (!this.f16660k) {
            SparseArray sparseArray = new SparseArray(1);
            for (int i6 = 0; i6 < inputFilterArr.length; i6++) {
                InputFilter inputFilter = inputFilterArr[i6];
                if (inputFilter instanceof f) {
                    sparseArray.put(i6, inputFilter);
                }
            }
            if (sparseArray.size() == 0) {
                return inputFilterArr;
            }
            int length = inputFilterArr.length;
            InputFilter[] inputFilterArr2 = new InputFilter[inputFilterArr.length - sparseArray.size()];
            int i10 = 0;
            for (int i11 = 0; i11 < length; i11++) {
                if (sparseArray.indexOfKey(i11) < 0) {
                    inputFilterArr2[i10] = inputFilterArr[i11];
                    i10++;
                }
            }
            return inputFilterArr2;
        }
        int length2 = inputFilterArr.length;
        int i12 = 0;
        while (true) {
            f fVar = this.f16659j;
            if (i12 >= length2) {
                InputFilter[] inputFilterArr3 = new InputFilter[inputFilterArr.length + 1];
                System.arraycopy(inputFilterArr, 0, inputFilterArr3, 0, length2);
                inputFilterArr3[length2] = fVar;
                return inputFilterArr3;
            }
            if (inputFilterArr[i12] == fVar) {
                return inputFilterArr;
            }
            i12++;
        }
    }

    @Override // w6.e
    public final boolean h() {
        return this.f16660k;
    }

    @Override // w6.e
    public final void k(boolean z2) {
        if (z2) {
            TextView textView = this.f16658i;
            textView.setTransformationMethod(o(textView.getTransformationMethod()));
        }
    }

    @Override // w6.e
    public final void n(boolean z2) {
        this.f16660k = z2;
        TextView textView = this.f16658i;
        textView.setTransformationMethod(o(textView.getTransformationMethod()));
        textView.setFilters(c(textView.getFilters()));
    }

    @Override // w6.e
    public final TransformationMethod o(TransformationMethod transformationMethod) {
        if (this.f16660k) {
            return ((transformationMethod instanceof k) || (transformationMethod instanceof PasswordTransformationMethod)) ? transformationMethod : new k(transformationMethod);
        }
        return transformationMethod instanceof k ? ((k) transformationMethod).f16666a : transformationMethod;
    }
}

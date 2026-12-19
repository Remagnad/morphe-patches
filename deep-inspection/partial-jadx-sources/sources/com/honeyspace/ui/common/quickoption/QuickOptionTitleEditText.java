package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.TextView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.util.EditTitleFilter;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionTitleEditText extends EditText implements View.OnFocusChangeListener, TextView.OnEditorActionListener {
    public static final Companion Companion = new Companion(null);
    private static final int MAX_SIZE = 30;
    private boolean dockedTaskbar;
    private PopupAnchorInfo itemInfo;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.QuickOptionTitleEditText$onFocusChange$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.QuickOptionTitleEditText$onFocusChange$1", f = "QuickOptionTitleEditText.kt", i = {}, l = {73}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ String $newTitle;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$newTitle = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return QuickOptionTitleEditText.this.new AnonymousClass1(this.$newTitle, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                PopupAnchorInfo popupAnchorInfo = QuickOptionTitleEditText.this.itemInfo;
                if (popupAnchorInfo == null) {
                    k.Z("itemInfo");
                    throw null;
                }
                BaseItem itemInfo = popupAnchorInfo.getItemInfo();
                k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                MutableSharedFlow<CharSequence> updateLabel = ((FolderItem) itemInfo).getFolderEvent().getUpdateLabel();
                String str = this.$newTitle;
                this.label = 1;
                if (updateLabel.emit(str, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public QuickOptionTitleEditText(Context context) {
        this(context, null, 2, 0 == true ? 1 : 0);
    }

    public final boolean getDockedTaskbar() {
        return this.dockedTaskbar;
    }

    public final BaseItem getPopupItemInfo() {
        PopupAnchorInfo popupAnchorInfo = this.itemInfo;
        if (popupAnchorInfo != null) {
            return popupAnchorInfo.getItemInfo();
        }
        k.Z("itemInfo");
        throw null;
    }

    @Override // android.widget.TextView, android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        k.m(editorInfo, "outAttrs");
        InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        int i6 = editorInfo.imeOptions;
        int i10 = i6 & ScoverState.TYPE_NFC_SMART_COVER;
        if ((i10 & 6) != 0) {
            editorInfo.imeOptions = (i6 ^ i10) | 6;
        }
        int i11 = editorInfo.imeOptions;
        if ((1073741824 & i11) != 0) {
            editorInfo.imeOptions = i11 & (-1073741825);
        }
        return inputConnectionOnCreateInputConnection;
    }

    @Override // android.widget.TextView.OnEditorActionListener
    public boolean onEditorAction(TextView textView, int i6, KeyEvent keyEvent) {
        if (i6 != 6) {
            return false;
        }
        clearFocus();
        return true;
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        setOnFocusChangeListener(this);
        setSelectAllOnFocus(false);
        setFocusableInTouchMode(true);
        setEnabled(false);
        EditTitleFilter editTitleFilter = EditTitleFilter.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        setFilters(EditTitleFilter.getFilter$default(editTitleFilter, context, this, 30, false, 8, null));
        setPrivateImeOptions("disableImage=true");
        setPrivateImeOptions("disableSticker=true;disableGifKeyboard=true");
    }

    @Override // android.view.View.OnFocusChangeListener
    public void onFocusChange(View view, boolean z2) {
        if (z2) {
            setHint("");
            if (k.d(getText().toString(), getContext().getResources().getString(R.string.folder_name_hint))) {
                setTextColor(getContext().getResources().getColor(R.color.quick_option_popup_title_text_color, null));
                setText("");
            }
            ((InputMethodManager) getContext().getSystemService(InputMethodManager.class)).showSoftInput(this, 0);
            return;
        }
        setHint(getResources().getString(R.string.folder_name_hint));
        String string = getText().toString();
        int length = string.length() - 1;
        int i6 = 0;
        boolean z3 = false;
        while (i6 <= length) {
            boolean z9 = k.o(string.charAt(!z3 ? i6 : length), 32) <= 0;
            if (z3) {
                if (!z9) {
                    break;
                } else {
                    length--;
                }
            } else if (z9) {
                i6++;
            } else {
                z3 = true;
            }
        }
        String string2 = string.subSequence(i6, length + 1).toString();
        if (!k.d(string2, string)) {
            setText(string2);
        }
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new AnonymousClass1(string2, null), 3, null);
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onKeyPreIme(int i6, KeyEvent keyEvent) {
        if (i6 == 4) {
            clearFocus();
        }
        return super.onKeyPreIme(i6, keyEvent);
    }

    public final void setDockedTaskbar(boolean z2) {
        EditTitleFilter editTitleFilter = EditTitleFilter.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        setFilters(editTitleFilter.getFilter(context, this, 30, z2));
        this.dockedTaskbar = z2;
    }

    public final void setItemInfo(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        this.itemInfo = popupAnchorInfo;
    }

    public /* synthetic */ QuickOptionTitleEditText(Context context, AttributeSet attributeSet, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? null : attributeSet);
    }

    public QuickOptionTitleEditText(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }
}

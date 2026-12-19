package androidx.databinding.adapters;

import androidx.cardview.widget.CardView;

/* JADX INFO: loaded from: classes.dex */
public class CardViewBindingAdapter {
    public static void setContentPadding(CardView cardView, int i6) {
        cardView.b(i6, i6, i6, i6);
    }

    public static void setContentPaddingBottom(CardView cardView, int i6) {
        cardView.b(cardView.getContentPaddingLeft(), cardView.getContentPaddingTop(), cardView.getContentPaddingRight(), i6);
    }

    public static void setContentPaddingLeft(CardView cardView, int i6) {
        cardView.b(i6, cardView.getContentPaddingTop(), cardView.getContentPaddingRight(), cardView.getContentPaddingBottom());
    }

    public static void setContentPaddingRight(CardView cardView, int i6) {
        cardView.b(cardView.getContentPaddingLeft(), cardView.getContentPaddingTop(), i6, cardView.getContentPaddingBottom());
    }

    public static void setContentPaddingTop(CardView cardView, int i6) {
        cardView.b(cardView.getContentPaddingLeft(), i6, cardView.getContentPaddingRight(), cardView.getContentPaddingBottom());
    }
}

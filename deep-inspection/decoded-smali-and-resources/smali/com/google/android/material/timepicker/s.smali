.class public final Lcom/google/android/material/timepicker/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/material/timepicker/z;
.implements Lcom/google/android/material/timepicker/o;


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Lcom/google/android/material/timepicker/l;

.field public final i:Lcom/google/android/material/timepicker/q;

.field public final j:Lcom/google/android/material/timepicker/q;

.field public final k:Lcom/google/android/material/timepicker/ChipTextInputComboView;

.field public final l:Lcom/google/android/material/timepicker/ChipTextInputComboView;

.field public final m:Landroid/widget/EditText;

.field public final n:Landroid/widget/EditText;

.field public o:Lcom/google/android/material/button/MaterialButtonToggleGroup;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Lcom/google/android/material/timepicker/l;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lcom/google/android/material/timepicker/q;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0}, Lcom/google/android/material/timepicker/q;-><init>(ILjava/lang/Object;)V

    iput-object v3, v0, Lcom/google/android/material/timepicker/s;->i:Lcom/google/android/material/timepicker/q;

    new-instance v5, Lcom/google/android/material/timepicker/q;

    const/4 v6, 0x1

    invoke-direct {v5, v6, v0}, Lcom/google/android/material/timepicker/q;-><init>(ILjava/lang/Object;)V

    iput-object v5, v0, Lcom/google/android/material/timepicker/s;->j:Lcom/google/android/material/timepicker/q;

    iput-object v1, v0, Lcom/google/android/material/timepicker/s;->e:Landroid/widget/LinearLayout;

    iput-object v2, v0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0a02f5

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/google/android/material/timepicker/ChipTextInputComboView;

    iput-object v8, v0, Lcom/google/android/material/timepicker/s;->k:Lcom/google/android/material/timepicker/ChipTextInputComboView;

    const v9, 0x7f0a02f2

    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/google/android/material/timepicker/ChipTextInputComboView;

    iput-object v9, v0, Lcom/google/android/material/timepicker/s;->l:Lcom/google/android/material/timepicker/ChipTextInputComboView;

    const v10, 0x7f0a02f4

    invoke-virtual {v8, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    const v12, 0x7f130155

    invoke-virtual {v7, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, 0x7f130154

    invoke-virtual {v7, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0xc

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const v10, 0x7f0a0495

    invoke-virtual {v8, v10, v7}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setTag(ILjava/lang/Object;)V

    const/16 v7, 0xa

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v9, v10, v7}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setTag(ILjava/lang/Object;)V

    iget v7, v2, Lcom/google/android/material/timepicker/l;->i:I

    if-nez v7, :cond_0

    const v7, 0x7f0a02f1

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/google/android/material/button/MaterialButtonToggleGroup;

    iput-object v7, v0, Lcom/google/android/material/timepicker/s;->o:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    new-instance v10, Lcom/google/android/material/timepicker/t;

    invoke-direct {v10, v6, v0}, Lcom/google/android/material/timepicker/t;-><init>(ILjava/lang/Object;)V

    iget-object v7, v7, Lcom/google/android/material/button/MaterialButtonToggleGroup;->i:Ljava/util/LinkedHashSet;

    invoke-virtual {v7, v10}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    iget-object v7, v0, Lcom/google/android/material/timepicker/s;->o:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    invoke-virtual {v7, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/material/timepicker/s;->d()V

    :cond_0
    new-instance v7, Lcom/google/android/material/timepicker/u;

    invoke-direct {v7, v6, v0}, Lcom/google/android/material/timepicker/u;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v9, v7}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v7}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v7, v9, Lcom/google/android/material/timepicker/ChipTextInputComboView;->i:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/TextView;->getFilters()[Landroid/text/InputFilter;

    move-result-object v10

    array-length v11, v10

    add-int/2addr v11, v6

    invoke-static {v10, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/text/InputFilter;

    array-length v10, v10

    iget-object v12, v2, Lcom/google/android/material/timepicker/l;->h:Lcom/google/android/material/timepicker/i;

    aput-object v12, v11, v10

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    iget-object v7, v8, Lcom/google/android/material/timepicker/ChipTextInputComboView;->i:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/TextView;->getFilters()[Landroid/text/InputFilter;

    move-result-object v10

    array-length v11, v10

    add-int/2addr v11, v6

    invoke-static {v10, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/text/InputFilter;

    array-length v10, v10

    iget-object v12, v2, Lcom/google/android/material/timepicker/l;->e:Lcom/google/android/material/timepicker/i;

    aput-object v12, v11, v10

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    iget-object v7, v9, Lcom/google/android/material/timepicker/ChipTextInputComboView;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v7}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v10

    iput-object v10, v0, Lcom/google/android/material/timepicker/s;->m:Landroid/widget/EditText;

    iget-object v11, v8, Lcom/google/android/material/timepicker/ChipTextInputComboView;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v11}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v12

    iput-object v12, v0, Lcom/google/android/material/timepicker/s;->n:Landroid/widget/EditText;

    new-instance v13, Lcom/google/android/material/timepicker/p;

    invoke-direct {v13, v9, v8, v2}, Lcom/google/android/material/timepicker/p;-><init>(Lcom/google/android/material/timepicker/ChipTextInputComboView;Lcom/google/android/material/timepicker/ChipTextInputComboView;Lcom/google/android/material/timepicker/l;)V

    new-instance v14, Lcom/google/android/material/timepicker/r;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    const v6, 0x7f130147

    invoke-direct {v14, v15, v6, v2, v4}, Lcom/google/android/material/timepicker/r;-><init>(Landroid/content/Context;ILcom/google/android/material/timepicker/l;I)V

    iget-object v4, v9, Lcom/google/android/material/timepicker/ChipTextInputComboView;->e:Lcom/google/android/material/chip/Chip;

    invoke-static {v4, v14}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    new-instance v4, Lcom/google/android/material/timepicker/r;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v6, 0x7f130149

    const/4 v9, 0x1

    invoke-direct {v4, v1, v6, v2, v9}, Lcom/google/android/material/timepicker/r;-><init>(Landroid/content/Context;ILcom/google/android/material/timepicker/l;I)V

    iget-object v1, v8, Lcom/google/android/material/timepicker/ChipTextInputComboView;->e:Lcom/google/android/material/chip/Chip;

    invoke-static {v1, v4}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {v0, v2}, Lcom/google/android/material/timepicker/s;->a(Lcom/google/android/material/timepicker/l;)V

    invoke-virtual {v7}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v11}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v1

    const v2, 0x10000005

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setImeOptions(I)V

    const v2, 0x10000006

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setImeOptions(I)V

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    invoke-virtual {v0, v13}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual {v1, v13}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/material/timepicker/l;)V
    .locals 9

    iget-object v0, p0, Lcom/google/android/material/timepicker/s;->m:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/google/android/material/timepicker/s;->j:Lcom/google/android/material/timepicker/q;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v2, p0, Lcom/google/android/material/timepicker/s;->n:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/google/android/material/timepicker/s;->i:Lcom/google/android/material/timepicker/q;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v4, p0, Lcom/google/android/material/timepicker/s;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget-object v4, v4, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    iget v7, p1, Lcom/google/android/material/timepicker/l;->k:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const-string v7, "%02d"

    invoke-static {v4, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/google/android/material/timepicker/l;->b()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v8

    invoke-static {v4, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Lcom/google/android/material/timepicker/s;->k:Lcom/google/android/material/timepicker/ChipTextInputComboView;

    invoke-virtual {v4, v6}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->a(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/google/android/material/timepicker/s;->l:Lcom/google/android/material/timepicker/ChipTextInputComboView;

    invoke-virtual {v4, p1}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/s;->d()V

    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {p0, v0}, Lcom/google/android/material/timepicker/s;->a(Lcom/google/android/material/timepicker/l;)V

    return-void
.end method

.method public final c(I)V
    .locals 4

    iget-object v0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    iput p1, v0, Lcom/google/android/material/timepicker/l;->l:I

    const/16 v0, 0xc

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object v3, p0, Lcom/google/android/material/timepicker/s;->k:Lcom/google/android/material/timepicker/ChipTextInputComboView;

    invoke-virtual {v3, v0}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setChecked(Z)V

    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    iget-object p1, p0, Lcom/google/android/material/timepicker/s;->l:Lcom/google/android/material/timepicker/ChipTextInputComboView;

    invoke-virtual {p1, v1}, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setChecked(Z)V

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/s;->d()V

    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/material/timepicker/s;->o:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    iget p0, p0, Lcom/google/android/material/timepicker/l;->m:I

    if-nez p0, :cond_1

    const p0, 0x7f0a02ef

    goto :goto_0

    :cond_1
    const p0, 0x7f0a02f0

    :goto_0
    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/google/android/material/button/MaterialButtonToggleGroup;->b(IZ)V

    return-void
.end method

.method public final hide()V
    .locals 3

    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->e:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Ln0/g;->a:Ljava/lang/Object;

    const-class v2, Landroid/view/inputmethod/InputMethodManager;

    invoke-static {v1, v2}, Lo0/c;->b(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final show()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/material/timepicker/s;->e:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    iget v0, v0, Lcom/google/android/material/timepicker/l;->l:I

    invoke-virtual {p0, v0}, Lcom/google/android/material/timepicker/s;->c(I)V

    return-void
.end method

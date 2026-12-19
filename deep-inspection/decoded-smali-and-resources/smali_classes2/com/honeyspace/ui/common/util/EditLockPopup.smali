.class public final Lcom/honeyspace/ui/common/util/EditLockPopup;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

.field private static firstBottom:I

.field public static popupContext:Landroid/content/Context;

.field private static final saLogging$delegate:Lmm/d;

.field private static snackBar:Lx6/o;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/EditLockPopup;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    const-string v0, "EditLockPopup"

    sput-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->tag:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup$saLogging$2;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup$saLogging$2;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->saLogging$delegate:Lmm/d;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lx6/o;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createSnackBar$lambda$6(Lx6/o;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$setFirstBottom$p(I)V
    .locals 0

    sput p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->firstBottom:I

    return-void
.end method

.method public static final synthetic access$setSnackBar$p(Lx6/o;)V
    .locals 0

    sput-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->snackBar:Lx6/o;

    return-void
.end method

.method public static synthetic b(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createSnackBar$lambda$4$lambda$3$lambda$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow(Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;)V

    return-void
.end method

.method private final createSnackBar(Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;)Lx6/o;
    .locals 6

    sget p0, Lcom/honeyspace/ui/common/R$string;->home_screen_layout_is_locked:I

    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p2, p0}, Lx6/o;->g(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Lx6/o;

    move-result-object p0

    new-instance p2, Lcom/honeyspace/ui/common/util/EditLockPopup$createSnackBar$snackBar$1;

    invoke-direct {p2}, Lcom/honeyspace/ui/common/util/EditLockPopup$createSnackBar$snackBar$1;-><init>()V

    iget-object v1, p0, Lx6/m;->n:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lx6/m;->n:Ljava/util/ArrayList;

    :cond_0
    iget-object v1, p0, Lx6/m;->n:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lx6/m;->c:Lx6/l;

    if-eqz p3, :cond_2

    const-string p3, "createSnackBar$lambda$4$lambda$3"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->isLayoutRequested()Z

    move-result p3

    if-nez p3, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p3

    invoke-static {p3}, Lcom/honeyspace/ui/common/util/EditLockPopup;->access$setFirstBottom$p(I)V

    goto :goto_0

    :cond_1
    new-instance p3, Lcom/honeyspace/ui/common/util/EditLockPopup$createSnackBar$lambda$4$lambda$3$$inlined$doOnLayout$1;

    invoke-direct {p3, p2}, Lcom/honeyspace/ui/common/util/EditLockPopup$createSnackBar$lambda$4$lambda$3$$inlined$doOnLayout$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p3

    new-instance v1, Lcom/honeyspace/ui/common/util/b;

    invoke-direct {v1, p2}, Lcom/honeyspace/ui/common/util/b;-><init>(Lx6/l;)V

    invoke-virtual {p3, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_2
    sget p3, Lcom/honeyspace/ui/common/R$string;->quick_option_widget_settings:I

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Landroidx/picker/widget/o;

    const/4 v2, 0x3

    invoke-direct {v1, p0, p1, v2, p4}, Landroidx/picker/widget/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 p4, 0x0

    invoke-virtual {p2, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {v2}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getActionView()Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p2, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0802af

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lx6/o;->u:Z

    invoke-virtual {v2, p4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p3, Lv1/d;

    const/4 v3, 0x7

    invoke-direct {p3, v3, p0, v1}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p3, p0, Lx6/m;->b:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0707ff

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->fontScale:F

    const v4, 0x3f99999a    # 1.2f

    cmpl-float v5, v3, v4

    if-lez v5, :cond_3

    int-to-float v1, v1

    div-float/2addr v1, v3

    mul-float/2addr v1, v4

    invoke-virtual {v2, p4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_3
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    if-eqz p3, :cond_4

    const-string v1, "show_button_background"

    invoke-static {p3, v1, p4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p3

    if-ne p3, v0, :cond_4

    goto :goto_1

    :cond_4
    move v0, p4

    :goto_1
    invoke-static {v2, v0}, Lk9/c;->D0(Landroid/widget/TextView;Z)V

    goto :goto_2

    :cond_5
    const/16 p3, 0x8

    invoke-virtual {v2, p3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-boolean p4, p0, Lx6/o;->u:Z

    :goto_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p3, Lcom/honeyspace/ui/common/R$color;->edit_lock_popup_action_text_color:I

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {p2}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getActionView()Landroid/widget/Button;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method private static final createSnackBar$lambda$4$lambda$3$lambda$2(Landroid/view/View;)V
    .locals 2

    const-string v0, "$this_with"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->firstBottom:I

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static final createSnackBar$lambda$6(Lx6/o;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)V
    .locals 0

    const-string p3, "$snackBar"

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$context"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x3

    invoke-virtual {p0, p3}, Lx6/m;->a(I)V

    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/EditLockPopup;->startSettings(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/util/EditLockPopup;->insertSALogging(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    :cond_0
    return-void
.end method

.method private final getLoggingEventId(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;
    .locals 0

    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    :goto_0
    if-eqz p0, :cond_1

    const-string p0, "1090"

    goto :goto_1

    :cond_1
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p0, :cond_2

    const-string p0, "1091"

    goto :goto_1

    :cond_2
    const-string p0, "1089"

    :goto_1
    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->saLogging$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method private final insertSALogging(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 10

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->getPopupContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "103"

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/EditLockPopup;->getLoggingEventId(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method private final startSettings(Landroid/content/Context;)V
    .locals 2

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.android.homescreen.settings.HomeScreenSettingsActivity"

    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x8000

    invoke-virtual {p0, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, ":settings:fragment_args_key"

    const-string v1, "pref_lock_screen_layout"

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public final createAndShow(Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rootView"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "createAndShow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/EditLockPopup;->setPopupContext(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createSnackBar(Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;)Lx6/o;

    move-result-object p0

    invoke-virtual {p0}, Lx6/o;->h()V

    sput-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->snackBar:Lx6/o;

    return-void
.end method

.method public final getPopupContext()Landroid/content/Context;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->popupContext:Landroid/content/Context;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "popupContext"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isShown()Z
    .locals 2

    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->snackBar:Lx6/o;

    if-eqz p0, :cond_0

    invoke-static {}, Lx6/r;->b()Lx6/r;

    move-result-object v0

    iget-object p0, p0, Lx6/m;->p:Lx6/h;

    iget-object v1, v0, Lx6/r;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {v0, p0}, Lx6/r;->c(Lx6/h;)Z

    move-result p0

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final setPopupContext(Landroid/content/Context;)V
    .locals 0

    const-string p0, "<set-?>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lcom/honeyspace/ui/common/util/EditLockPopup;->popupContext:Landroid/content/Context;

    return-void
.end method

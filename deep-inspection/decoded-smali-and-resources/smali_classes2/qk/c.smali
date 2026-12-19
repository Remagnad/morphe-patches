.class public final Lqk/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic u:[Lbn/o;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

.field public final i:Ljava/lang/String;

.field public j:Landroid/widget/FrameLayout;

.field public k:Landroid/widget/ImageView;

.field public l:Landroid/widget/FrameLayout;

.field public m:Landroid/widget/ImageView;

.field public n:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentSearchView;

.field public o:Landroid/widget/EditText;

.field public final p:Lxm/a;

.field public final q:Landroid/os/Handler;

.field public r:J

.field public s:Landroidx/activity/result/d;

.field public final t:Ljc/q1;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/m;

    const-class v2, Lqk/c;

    const-string v3, "headerColor"

    const-string v4, "getHeaderColor()I"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lqk/c;->u:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqk/c;->e:Landroid/content/Context;

    iput-object p2, p0, Lqk/c;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    const-string p1, "FromRecent.Header"

    iput-object p1, p0, Lqk/c;->i:Ljava/lang/String;

    new-instance p1, Lxm/a;

    invoke-direct {p1}, Lxm/a;-><init>()V

    iput-object p1, p0, Lqk/c;->p:Lxm/a;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lqk/c;->q:Landroid/os/Handler;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lqk/c;->r:J

    new-instance p1, Ljc/q1;

    const/16 p2, 0x10

    invoke-direct {p1, p2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lqk/c;->t:Ljc/q1;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    sget-object v0, Lqk/c;->u:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lqk/c;->p:Lxm/a;

    invoke-virtual {v1, p0, v0}, Lxm/a;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final b(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    instance-of v0, p1, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/graphics/drawable/RippleDrawable;

    iget-object p0, p0, Lqk/c;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f06010c

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lqk/c;->i:Ljava/lang/String;

    return-object p0
.end method

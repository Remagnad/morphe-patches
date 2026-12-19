.class public abstract Ld9/z0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/RelativeLayout;

.field public final h:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

.field public final i:Landroid/widget/FrameLayout;

.field public final j:Landroid/widget/RelativeLayout;

.field public k:Landroid/graphics/Insets;

.field public l:Lp9/d;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/RelativeLayout;Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;Landroid/widget/FrameLayout;Landroid/widget/RelativeLayout;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/z0;->e:Landroid/widget/RelativeLayout;

    iput-object p4, p0, Ld9/z0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    iput-object p5, p0, Ld9/z0;->i:Landroid/widget/FrameLayout;

    iput-object p6, p0, Ld9/z0;->j:Landroid/widget/RelativeLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Landroid/graphics/Insets;)V
.end method

.method public abstract d(Lp9/d;)V
.end method

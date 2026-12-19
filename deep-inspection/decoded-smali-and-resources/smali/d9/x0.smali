.class public abstract Ld9/x0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

.field public final h:Landroid/widget/LinearLayout;

.field public final i:Landroid/widget/FrameLayout;

.field public j:Landroid/graphics/Insets;

.field public k:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/x0;->e:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    iput-object p4, p0, Ld9/x0;->h:Landroid/widget/LinearLayout;

    iput-object p5, p0, Ld9/x0;->i:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Landroid/graphics/Insets;)V
.end method

.method public abstract d(Ljava/lang/Integer;)V
.end method

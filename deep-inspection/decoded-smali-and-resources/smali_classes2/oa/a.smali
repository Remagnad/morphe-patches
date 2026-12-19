.class public abstract Loa/a;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic m:I


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Landroid/widget/LinearLayout;

.field public final i:Landroid/widget/FrameLayout;

.field public final j:Loa/q;

.field public k:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

.field public l:Lra/b;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Loa/q;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Loa/a;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Loa/a;->h:Landroid/widget/LinearLayout;

    iput-object p5, p0, Loa/a;->i:Landroid/widget/FrameLayout;

    iput-object p6, p0, Loa/a;->j:Loa/q;

    return-void
.end method


# virtual methods
.method public abstract c(Lra/b;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V
.end method

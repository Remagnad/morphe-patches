.class public abstract Loa/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic n:I


# instance fields
.field public final e:Landroid/widget/RelativeLayout;

.field public final h:Loa/s;

.field public final i:Landroid/widget/FrameLayout;

.field public final j:Loa/w;

.field public final k:Landroid/widget/FrameLayout;

.field public l:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

.field public m:Lra/b;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/RelativeLayout;Loa/s;Landroid/widget/FrameLayout;Loa/w;Landroid/widget/FrameLayout;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Loa/c;->e:Landroid/widget/RelativeLayout;

    iput-object p4, p0, Loa/c;->h:Loa/s;

    iput-object p5, p0, Loa/c;->i:Landroid/widget/FrameLayout;

    iput-object p6, p0, Loa/c;->j:Loa/w;

    iput-object p7, p0, Loa/c;->k:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lra/b;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V
.end method

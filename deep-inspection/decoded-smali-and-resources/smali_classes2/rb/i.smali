.class public abstract Lrb/i;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic o:I


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Landroid/widget/LinearLayout;

.field public final i:Landroid/widget/Button;

.field public final j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

.field public final k:Landroid/widget/Button;

.field public final l:Landroid/widget/LinearLayout;

.field public m:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

.field public n:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;Landroid/widget/Button;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lrb/i;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lrb/i;->h:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lrb/i;->i:Landroid/widget/Button;

    iput-object p6, p0, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    iput-object p7, p0, Lrb/i;->k:Landroid/widget/Button;

    iput-object p8, p0, Lrb/i;->l:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V
.end method

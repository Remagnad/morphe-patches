.class public abstract Lrb/g;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Landroid/widget/TextView;

.field public i:Ljava/lang/String;

.field public j:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lrb/g;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lrb/g;->h:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public abstract c(Ljava/lang/String;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V
.end method

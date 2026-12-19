.class public abstract Lva/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic i:I


# instance fields
.field public final e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

.field public h:Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroidx/picker/widget/SeslAppPickerSelectLayout;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lva/c;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;)V
.end method

.class public abstract Lef/i0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/FrameLayout;

.field public final h:Landroidx/appcompat/widget/AppCompatImageButton;

.field public final i:Landroid/widget/EditText;

.field public final j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

.field public k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroidx/appcompat/widget/AppCompatImageButton;Landroid/widget/EditText;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/i0;->e:Landroid/widget/FrameLayout;

    iput-object p4, p0, Lef/i0;->h:Landroidx/appcompat/widget/AppCompatImageButton;

    iput-object p5, p0, Lef/i0;->i:Landroid/widget/EditText;

    iput-object p6, p0, Lef/i0;->j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method

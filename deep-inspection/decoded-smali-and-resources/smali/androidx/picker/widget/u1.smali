.class public abstract Landroidx/picker/widget/u1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroidx/picker/widget/SeslTimePicker;

.field public final b:Landroid/content/Context;

.field public c:Ljava/util/Locale;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslTimePicker;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    iput-object p2, p0, Landroidx/picker/widget/u1;->b:Landroid/content/Context;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/u1;->a(Ljava/util/Locale;)V

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/util/Locale;)V
.end method

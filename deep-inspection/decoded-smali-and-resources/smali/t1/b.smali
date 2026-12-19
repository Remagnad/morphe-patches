.class public final Lt1/b;
.super Landroidx/picker/features/observable/e;
.source "SourceFile"


# instance fields
.field public final synthetic b:Ln2/e;


# direct methods
.method public constructor <init>(Ln2/e;Ln2/e;)V
    .locals 0

    iput-object p2, p0, Lt1/b;->b:Ln2/e;

    invoke-direct {p0, p1}, Landroidx/picker/features/observable/e;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(Lbn/o;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lt1/b;->b:Ln2/e;

    iget-object p0, p0, Ln2/e;->c:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final b(Lbn/o;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Lt1/b;->b:Ln2/e;

    iput-object p2, p0, Ln2/e;->c:Landroid/graphics/drawable/Drawable;

    return-void
.end method

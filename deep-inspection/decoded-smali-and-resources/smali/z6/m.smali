.class public final Lz6/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz6/e;


# instance fields
.field public final a:Landroidx/viewpager2/widget/ViewPager2;

.field public final b:Z


# direct methods
.method public constructor <init>(Landroidx/viewpager2/widget/ViewPager2;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz6/m;->a:Landroidx/viewpager2/widget/ViewPager2;

    iput-boolean p2, p0, Lz6/m;->b:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final b(Lz6/g;)V
    .locals 1

    iget p1, p1, Lz6/g;->e:I

    iget-boolean v0, p0, Lz6/m;->b:Z

    iget-object p0, p0, Lz6/m;->a:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p0, p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->b(IZ)V

    return-void
.end method

.method public final c()V
    .locals 0

    return-void
.end method

.class public final Lcom/freebuff/screenagent/Risk$Assessment;
.super Ljava/lang/Object;
.source "Risk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/Risk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Assessment"
.end annotation


# instance fields
.field public final reasons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final required:Z


# direct methods
.method public constructor <init>(ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-boolean p1, p0, Lcom/freebuff/screenagent/Risk$Assessment;->required:Z

    .line 38
    iput-object p2, p0, Lcom/freebuff/screenagent/Risk$Assessment;->reasons:Ljava/util/List;

    .line 39
    return-void
.end method

.class public final enum Lcom/freebuff/screenagent/FloatingButtonView$Mode;
.super Ljava/lang/Enum;
.source "FloatingButtonView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/FloatingButtonView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/freebuff/screenagent/FloatingButtonView$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/freebuff/screenagent/FloatingButtonView$Mode;

.field public static final enum ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

.field public static final enum IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

.field public static final enum LISTENING:Lcom/freebuff/screenagent/FloatingButtonView$Mode;


# direct methods
.method private static synthetic $values()[Lcom/freebuff/screenagent/FloatingButtonView$Mode;
    .locals 3

    .line 16
    sget-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->LISTENING:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v2, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    filled-new-array {v0, v1, v2}, [Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 16
    new-instance v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/freebuff/screenagent/FloatingButtonView$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    new-instance v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    const-string v1, "LISTENING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/freebuff/screenagent/FloatingButtonView$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->LISTENING:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    new-instance v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    const-string v1, "ACTIVE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/freebuff/screenagent/FloatingButtonView$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    invoke-static {}, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->$values()[Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->$VALUES:[Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/freebuff/screenagent/FloatingButtonView$Mode;
    .locals 1

    .line 16
    const-class v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    return-object p0
.end method

.method public static values()[Lcom/freebuff/screenagent/FloatingButtonView$Mode;
    .locals 1

    .line 16
    sget-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->$VALUES:[Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    invoke-virtual {v0}, [Lcom/freebuff/screenagent/FloatingButtonView$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    return-object v0
.end method

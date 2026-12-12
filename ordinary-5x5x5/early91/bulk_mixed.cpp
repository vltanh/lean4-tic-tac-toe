// Mixed tables reserve 0xfffffffe for response books. Their Python
// verifier independently binds and replays every such book.
#define FIVECUBE_BULK_ALLOW_DEFERRED
#include "../bulk_verify/check.cpp"

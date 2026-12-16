// Fixture: safe gorilla/csrf shapes (issue #1135)
package main

import (
	"net/http"
	"os"

	"github.com/gorilla/csrf"
)

func routes() http.Handler {
	// Normal use: the Protect middleware validates the token on
	// every state-changing request.
	return csrf.Protect([]byte(os.Getenv("CSRF_KEY")))(http.HandlerFunc(transfer))
}

func transfer(w http.ResponseWriter, r *http.Request) {
	token := csrf.Token(r)
	_ = token
	// csrf.UnsafeSkipCheck(r) here would disable the token check:
	// inert in a comment.
	note := "csrf.UnsafeSkipCheck(r) in a string is not a call"
	_ = note
	moveMoney(r)
}

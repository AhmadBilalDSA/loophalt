// Fixture: gorilla/csrf check switched off (issue #1135). The same
// handler builds SQL by formatting, so the file trips the
// critical/high gate every vulnerable fixture is expected to trip.
package main

import (
	"fmt"
	"net/http"

	"github.com/gorilla/csrf"
)

func transfer(w http.ResponseWriter, r *http.Request) {
	csrf.UnsafeSkipCheck(r) // CSRF002
	amount := r.FormValue("amount")
	q := fmt.Sprintf("UPDATE accounts SET balance = balance - %s", amount) // SQLI003
	db.Query(q)
	moveMoney(r)
}

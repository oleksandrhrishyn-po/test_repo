// Add Print Button to Header
document.addEventListener('DOMContentLoaded', function() {
    // Wait for header to be available
    const header = document.querySelector('.md-header__inner');
    
    if (header) {
        // Create print button
        const printButton = document.createElement('button');
        printButton.className = 'md-header__button md-icon print-button';
        printButton.setAttribute('title', 'Print / Export to PDF (Ctrl+P)');
        printButton.setAttribute('aria-label', 'Print');
        
        // Add printer icon (Material Design Icons)
        printButton.innerHTML = `
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <path d="M18 3H6v4h12V3m1 11h-4v3H9v-3H5a2 2 0 0 1-2-2v-4a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2v4a2 2 0 0 1-2 2m-3-1a1 1 0 0 0 1-1 1 1 0 0 0-1-1 1 1 0 0 0-1 1 1 1 0 0 0 1 1m-3 5h6v-5H6v5h6"/>
            </svg>
        `;
        
        // Add click handler
        printButton.addEventListener('click', function(e) {
            e.preventDefault();
            window.print();
        });
        
        // Add styles to match theme toggle button
        const style = document.createElement('style');
        style.textContent = `
            .print-button {
                cursor: pointer;
                padding: 0;
                margin: 0;
                border: none;
                background: transparent;
                color: inherit;
            }
            .print-button svg {
                width: 1.2rem;
                height: 1.2rem;
                fill: currentColor;
                display: block;
            }
            @media print {
                .print-button {
                    display: none !important;
                }
            }
        `;
        document.head.appendChild(style);
        
        // Insert button at the end (right side of header)
        header.appendChild(printButton);
    }
});


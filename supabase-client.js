// Supabase client initialization
// This file handles the connection to Supabase and form submissions

let supabaseClient = null;

// Initialize Supabase client
function initSupabase() {
    if (typeof supabase === 'undefined') {
        console.error('Supabase library not loaded');
        return null;
    }
    
    if (!supabaseClient) {
        supabaseClient = supabase.createClient(
            SUPABASE_CONFIG.url,
            SUPABASE_CONFIG.anonKey
        );
    }
    
    return supabaseClient;
}

// Submit quote request to Supabase
async function submitQuoteRequest(formData) {
    const client = initSupabase();
    
    if (!client) {
        throw new Error('Supabase client not initialized');
    }
    
    const { data, error } = await client
        .from('quote_requests')
        .insert([
            {
                name: formData.name,
                email: formData.email,
                description: formData.description
            }
        ])
        .select();
    
    if (error) {
        console.error('Supabase error:', error);
        throw error;
    }
    
    return data;
}
